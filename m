From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration-ng: failed to find generated unit file
Date: Sat, 04 Oct 2025 20:29:33 +0000
Message-ID: <389928.c3368521825@nixpkgs.nixlore.dev>
In-Reply-To: <389928@nixpkgs.nixlore.dev>
References: <389928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389928#issuecomment-3368521825
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I found a fairly minimal config to reproduce the problem:
> 
>     * Add the following to your configuration.nix:
>       fileSystems."/test" = {
>         device = "//127.0.0.1/test1";
>         fsType = "cifs";
>         options = [
>           "nofail"
>           "x-systemd.automount"
>         ];
>       };
> 
>     * `nixos-rebuild switch`
> 
>     * Make any change to the mount point configuration, e.g. change `test1` to `test2`
> 
>     * `nixos-rebuild switch`
> 
>     * See `Error: Failed to open unit file /nix/store/hash-nixos-system-xyz/etc/systemd/system/test.mount`
> 
>     * There is no unit related to the mount point in `/etc/systemd/system/`
> 
>     * `systemctl list-units` shows `test.automount`
> 
>     * `/run/systemd/generator/` contains `test.automount` and `test.mount`

Thanks for this! Tested to work with https://github.com/NixOS/nixpkgs/pull/443001 applied. Well, tested that switching is fixed, not the CIFS mount :wink:
