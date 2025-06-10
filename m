From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cope: 0-unstable-2024-03-27 -> 0-unstable-2025-06-20
Date: Tue, 10 Jun 2025 11:07:48 +0000
Message-ID: <414717.rc2137611323@nixpkgs.nixlore.dev>
In-Reply-To: <414717.rc2137084790@nixpkgs.nixlore.dev>
References: <414717@nixpkgs.nixlore.dev> <414717.rc2137084790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414717#discussion_r2137611323
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cope/package.nix b/pkgs/by-name/co/cope/package.nix
> @@ -25,11 +25,13 @@ perlPackages.buildPerlPackage {
> [...]
> -    mkdir -p $out/bin
> -    mv $out/${perlPackages.perl.libPrefix}/${perlPackages.perl.version}/auto/share/dist/Cope/* $out/bin/
> +    mkdir -p $out/bin $out/libexec
> +    mv $out/${perlPackages.perl.libPrefix}/${perlPackages.perl.version}/auto/share/dist/Cope/* $out/libexec/
>      rm -r $out/${perlPackages.perl.libPrefix}/${perlPackages.perl.version}/auto
> +    # replace cope with a new cope
> +    cp $src/new-cope $out/bin/cope
> +    cp -f $src/new-cope $out/libexec/cope

Cope is a set of wrappers written in Perl to colourize command output, because of how Nix implements pathing the old version of cope w/ its wrappers must exist at a later package level (higher PATH precedence)  than the commands it trying wrap; writing a command into the same bin PATH creates conflict errors and breaks things… 

To workaround that limitation: if coreutils is installed as a system package, then (old) cope must install its wrappers as a user package or as profile package.  If `lsusb` (usbutils) is installed as a user package, then cope can only be installed as a profile package.  If `lspci` is then installed as a profile package cope can only be run as a nix-shell…

This is kind of painful and basically impossible to explain in a coherent way to end users who frankly shouldn’t need to care.

Enter `new-cope` (pictured in the screenshot) which is a re-write of `cope` in bash.  New cope is placed in `$out/bin/cope` by itself (no conflicting wrapper commands), then when `eval $(cope enable)` is run it finds its real path and starts searching one level up for the wrapper scripts in `$out/libexec`  it the prepends `$out/libexec` to `PATH` wrapping the commands in the same way cope would wrap them on a non-NixOS system.

new-cope is written in bash, which means it must replace “old” cope (Perl) after unit tests run to allow `eval $(cope disable)` to work once `libexec` is prepended to `PATH`.
