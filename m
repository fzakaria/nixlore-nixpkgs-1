From: "valpackett" <valpackett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uki: add bootspec extension
Date: Fri, 25 Jul 2025 18:51:40 +0000
Message-ID: <413434.c3119981288@nixpkgs.nixlore.dev>
In-Reply-To: <413434@nixpkgs.nixlore.dev>
References: <413434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413434#issuecomment-3119981288
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally figured out a way to actually do it! We have to do *everything* inside of the toplevel systemBuilder, that's the only way to avoid recursive dependencies. We have to build the UKI itself there (instead of a `pkgs.runCommand` derivation that is `system.build.uki`), and inject the result path into the bootspec just like the `boot.bootspec.writer` does for other things too/.
```nix
  boot.uki.settings.UKI.Cmdline = "NOPE"; # get the toplevel $out substitution in systemBuilderCommands

  system.systemBuilderCommands = ''
    ${pkgs.buildPackages.systemdUkify}/lib/systemd/ukify build \
      --config=${config.boot.uki.configFile} \
      --cmdline="init=$out/init ${toString config.boot.kernelParams}" \
      --output="$out/${config.system.boot.loader.ukiFile}"
  '';

  system.extraSystemBuilderCmds = ''
    ${pkgs.buildPackages.jq}/bin/jq \
      ".\"org.nixos.uki\".uki = \"$out/${config.system.boot.loader.ukiFile}\"" \
      <$out/boot.json >$out/boot.json.tmp && mv $out/boot.json.tmp $out/boot.json
  '';
```
This actually results in working paths:
```
❯ ls -la result
lrwxrwxrwx 1 val val 86 Jul 25 15:41 result@ -> /nix/store/4wrbkf06sf2i9zvns71m067nq4k53047-nixos-system-owo-25.11pre-git
❯ jaq '."org.nixos.uki"' result/boot.json
{
  "uki": "/nix/store/4wrbkf06sf2i9zvns71m067nq4k53047-nixos-system-owo-25.11pre-git/nixos.efi"
}
❯ bootctl kernel-inspect result/nixos.efi
Kernel Type: uki
    Cmdline: init=/nix/store/4wrbkf06sf2i9zvns71m067nq4k53047-nixos-system-owo-25.11pre-git/init console=tty1 root=fstab loglevel=4 lsm=landlock,yama,bpf
```
