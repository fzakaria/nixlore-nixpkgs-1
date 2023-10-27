From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib.systems.inspect:_isEfi_=E2=86=92_hasEfi_ren?= =?utf-8?q?ame?=
Date: Fri, 27 Oct 2023 09:56:40 +0000
Message-ID: <263711.rc1374343833@nixpkgs.nixlore.dev>
In-Reply-To: <263711.rc1374326891@nixpkgs.nixlore.dev>
References: <263711@nixpkgs.nixlore.dev> <263711.rc1374326891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263711#discussion_r1374343833
X-GitHub-Login: RaitoBezarius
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

Right, isLLVM avoids a mass rebuild though, if we remove it, this has to go to staging.
