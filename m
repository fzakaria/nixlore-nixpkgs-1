From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib.systems.inspect:_isEfi_=E2=86=92_hasEfi_ren?= =?utf-8?q?ame?=
Date: Fri, 27 Oct 2023 10:59:09 +0000
Message-ID: <263711.rc1374407153@nixpkgs.nixlore.dev>
In-Reply-To: <263711.rc1374326891@nixpkgs.nixlore.dev>
References: <263711@nixpkgs.nixlore.dev> <263711.rc1374326891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263711#discussion_r1374407153
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -202,6 +202,14 @@ stdenv.mkDerivation {
>          basename=$(basename "$variant")
>          wrap $basename ${./ld-wrapper.sh} $variant
>        done
> +    ''
> +    # Copy the lld-* variants if available.
> +    + lib.optionalString isLLVM ''

Better quality code forever >>> avoiding a mass rebuild once.  If you want, you could put the mass-rebuild-avoiding version in master, and then clean it up in staging.
