From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dasht, fbcat, hr, mwic and 5 more: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 19:58:21 +0000
Message-ID: <600701.rc4893144986@nixpkgs.nixlore.dev>
In-Reply-To: <600701.rc4886168149@nixpkgs.nixlore.dev>
References: <600701@nixpkgs.nixlore.dev> <600701.rc4886168149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600701#discussion_r4893144986
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaft/package.nix b/pkgs/by-name/ya/yaft/package.nix
> @@ -21,7 +22,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +  nativeBuildInputs = [
> +    ncurses # tic
> +  ];
> +
> +  buildInputs = [
> +    bashNonInteractive # Shebang of bin/yaft_wall
> +  ];

With strictDeps, `patchShebangs` only finds interpreters among the host inputs, so `#!/bin/sh` in `bin/yaft_wall` would stay unpatched. `bashNonInteractive` in `buildInputs` keeps it patched as before.
