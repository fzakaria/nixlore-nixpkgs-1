From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: fix linking with `lld` 17+
Date: Tue, 07 May 2024 19:11:26 +0000
Message-ID: <309884.rc1592946900@nixpkgs.nixlore.dev>
In-Reply-To: <309884.patch.647ac0a0d87b@nixpkgs.nixlore.dev>
References: <309884@nixpkgs.nixlore.dev> <309884.patch.647ac0a0d87b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309884#discussion_r1592946900
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
> @@ -28,6 +28,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # script unconditionally lists legacy compatibility symbols, even when they're
> +  # not exported: https://github.com/besser82/libxcrypt/issues/181
> +  env = let
> +    lld17Plus = stdenv.cc.bintools.isLLVM
> +      && lib.versionAtLeast stdenv.cc.bintools.version "17";
> +  in {
> +    NIX_LDFLAGS = lib.optionalString lld17Plus "--undefined-version";
> +  };

nit: using optonalAttrs to env will not cause rebuilds. as would conditionally adding `LDFLAGS` to the configureFlags i think.
```suggestion
  env = let
    lld17Plus = stdenv.cc.bintools.isLLVM
      && lib.versionAtLeast stdenv.cc.bintools.version "17";
  in lib.optionalAttrs lld17Plus {
    NIX_LDFLAGS = "--undefined-version";
  };
```
