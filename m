From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex: fix build by adding openssl.dev to buildInputs
Date: Mon, 07 Jul 2025 16:35:15 +0000
Message-ID: <423191.rc2190594562@nixpkgs.nixlore.dev>
In-Reply-To: <423191.patch.92b2f6bee1c1@nixpkgs.nixlore.dev>
References: <423191@nixpkgs.nixlore.dev> <423191.patch.92b2f6bee1c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423191#discussion_r2190594562
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -27,6 +27,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      pkg-config
>      openssl
>    ];
> +  buildInputs = [
> +    openssl.dev
> +  ];

1. `dev` outputs are already added in mkDerivation, no need to specify them.
2. The fix is actually more prosaic than it seems: the previous author incorrectly put `openssl` to `nativeBuildInputs`, when it's a library
```suggestion
  ];
  buildInputs = [
    openssl
  ];
```
