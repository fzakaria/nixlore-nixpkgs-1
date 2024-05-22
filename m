From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] castxml: fix build on darwin
Date: Wed, 22 May 2024 22:35:31 +0000
Message-ID: <313656.rc1610746862@nixpkgs.nixlore.dev>
In-Reply-To: <313656.patch.94490fd53141@nixpkgs.nixlore.dev>
References: <313656@nixpkgs.nixlore.dev> <313656.patch.94490fd53141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313656#discussion_r1610746862
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/castxml/package.nix b/pkgs/by-name/ca/castxml/package.nix
> @@ -37,20 +37,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ] ++ lib.optionals (!stdenv.isDarwin) [
> +    libclang
>    ];
>  
> -  propagatedBuildInputs = [
> +  propagatedBuildInputs = lib.optionals (!stdenv.isDarwin) [
>      libclang
>    ];

```suggestion
```
