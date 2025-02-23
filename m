From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lerc: fix build on FreeBSD
Date: Sun, 23 Feb 2025 09:42:37 +0000
Message-ID: <384466.rc1966724956@nixpkgs.nixlore.dev>
In-Reply-To: <384466.patch.4dc2c45a86c9@nixpkgs.nixlore.dev>
References: <384466@nixpkgs.nixlore.dev> <384466.patch.4dc2c45a86c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384466#discussion_r1966724956
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lerc/package.nix b/pkgs/by-name/le/lerc/package.nix
> @@ -23,14 +24,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        hash = "sha256-qaNR3QwLe0AB6vu1nXOh9KhlPdWM3DmgCJj4d0VdOUk=";
> +      })
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
> +      (fetchpatch {
> +        url = "https://raw.githubusercontent.com/freebsd/freebsd-ports/ee9e39ceb1af729ac33854b5f3de652cb5ce0eca/graphics/lerc/files/patch-_assert";
> +        hash = "sha256-agvGqgIsKS8v43UZdTVxDRDGbZdj2+AzKoQONvQumB4=";
> +        extraPrefix = "";

```suggestion

```
