From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lib.systems.inspect:_isEfi_=E2=86=92_hasEfi_ren?= =?utf-8?q?ame?=
Date: Fri, 27 Oct 2023 11:11:22 +0000
Message-ID: <263711.rc1374420040@nixpkgs.nixlore.dev>
In-Reply-To: <263711.rc1374326437@nixpkgs.nixlore.dev>
References: <263711@nixpkgs.nixlore.dev> <263711.rc1374326437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263711#discussion_r1374420040
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -202,6 +202,14 @@ stdenv.mkDerivation {
> [...]
>        done
> +    ''
> +    # Copy the lld-* variants if available.
> +    + lib.optionalString isLLVM ''
> +
> +       for variant in $ldPath/${targetPrefix}lld-*; do
> +        basename=$(basename "$variant")
> +        wrap $basename ${./ld-wrapper.sh} $variant

If I remember well, I was able to use it by disabling enough hardening stuff, but I will double check it.
But I'm pretty sure this is a Rust specific case.
