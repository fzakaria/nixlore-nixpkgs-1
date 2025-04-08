From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartsynchronize: init at 4.6.0
Date: Tue, 08 Apr 2025 16:12:20 +0000
Message-ID: <390039.rc2033554566@nixpkgs.nixlore.dev>
In-Reply-To: <390039.rc2031722430@nixpkgs.nixlore.dev>
References: <390039@nixpkgs.nixlore.dev> <390039.rc2031722430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390039#discussion_r2033554566
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartsynchronize/package.nix b/pkgs/by-name/sm/smartsynchronize/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    sed -i $out/bin/smartsynchronize \
> +      -e '1i#!/bin/bash'
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    sed -i '/ --login/d' bin/smartsynchronize.sh

@tmssngr : FYI: you can enter the package's build environment as follow:
```bash
$ cd /path/to/my/nixpkgs
$ NIXPKGS_ALLOW_UNFREE=1 nix develop --impure .#smartsynchronize
```
and from there get it to run only the unpack phase as follow:
```bash
$ runPhase unpackPhase
$ ls 
bin  changelog.txt  checksums  filemanager-themes  jre  lib  license.html  licenses  readme-linux.txt  smartsynchronize.url
```
You can then run subsequent phases, see <https://github.com/jraygauthier/jrg-nixpkgs/blob/master/doc/NixPackageBuildDebug.md#building-the-package-phase-by-phase> for more details.
