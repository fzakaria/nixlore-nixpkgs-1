From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: fix linking with `lld` 17+
Date: Tue, 07 May 2024 20:01:15 +0000
Message-ID: <309884.rc1592999280@nixpkgs.nixlore.dev>
In-Reply-To: <309884.rc1592946900@nixpkgs.nixlore.dev>
References: <309884@nixpkgs.nixlore.dev> <309884.rc1592946900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309884#discussion_r1592999280
X-GitHub-Login: rrbutani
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

Oh interesting! I didn't realize `configure` lets you pass those vars on the command line. TIL.

I ended up using `makeFlags` (I'm not sure how the existing conditional `LDFLAGS` there would interact with `LDFLAGS` passed to `configure`) but I can try switching to `configureFlags` if you feel that'd be more appropriate; PTAL
