From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: fix linking with `lld` 17+
Date: Wed, 08 May 2024 06:59:29 +0000
Message-ID: <309884.rc1593489866@nixpkgs.nixlore.dev>
In-Reply-To: <309884.rc1593242933@nixpkgs.nixlore.dev>
References: <309884@nixpkgs.nixlore.dev> <309884.rc1593242933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309884#discussion_r1593489866
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
> @@ -28,8 +28,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      ++ lib.optionals stdenv.hostPlatform.isWindows [ "-no-undefined" ]
> +
> +      # lld 17 sets `--no-undefined-version` by default and `libxcrypt`'s
> +      # version script unconditionally lists legacy compatibility symbols, even
> +      # when not exported: https://github.com/besser82/libxcrypt/issues/181
> +      ++ lib.optionals lld17Plus ["-Wl,--undefined-version"]
> +    ;
> +  in lib.optionals (linkFlags != []) [ "LDFLAGS='${toString linkFlags}'" ];

Pushed a fix using `LDFLAGS+=`, PTAL
