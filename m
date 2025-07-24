From: "valpackett" <valpackett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uki: add bootspec extension
Date: Thu, 24 Jul 2025 08:24:02 +0000
Message-ID: <413434.c3112530111@nixpkgs.nixlore.dev>
In-Reply-To: <413434@nixpkgs.nixlore.dev>
References: <413434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413434#issuecomment-3112530111
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least making the same definition in my own module results in…

```
       error: infinite recursion encountered
       at /nix/store/1l4nm55xcq55cdp1xz3x5mfgr4c24058-source/nixos/modules/system/boot/uki.nix:84:47:
           83|           Initrd = lib.mkOptionDefault "${config.system.build.initialRamdisk}/${config.system.boot.loader.initrdFile}";
           84|           Cmdline = lib.mkOptionDefault "init=${config.system.build.toplevel}/init ${toString config.boot.kernelParams}";
             |                                               ^
           85|           Stub = lib.mkOptionDefault "${pkgs.systemd}/lib/systemd/boot/efi/linux${efiArch}.efi.stub";
```

or if I also wanted to include the UKI in `image.repart`:

```
       error: infinite recursion encountered
       at /nix/store/95avhndl1r5d2a4gnkybjv6xqipnj57l-source/boot.nix:15:12:
           14|     # https://github.com/NixOS/nixpkgs/pull/413434
           15|     uki = "${config.system.build.uki}/${config.system.boot.loader.ukiFile}";
             |            ^
```

I already modified the systemd-boot script for #413077 but turns out we can't even get the info into the bootspec… :(
