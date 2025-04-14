From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] keepassxc: move to by-name, modernize, fix build on darwin
Date: Mon, 14 Apr 2025 16:07:42 +0000
Message-ID: <398600.rc2042466647@nixpkgs.nixlore.dev>
In-Reply-To: <398600.patch.10303baef489@nixpkgs.nixlore.dev>
References: <398600@nixpkgs.nixlore.dev> <398600.patch.10303baef489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398600#discussion_r2042466647
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
> @@ -127,35 +138,44 @@ stdenv.mkDerivation rec {
> [...]
> +    ]
> +    ++ lib.optionals withKeePassX11 [
> +      libsForQt5.qtx11extras
> +    ];
>  
> -  passthru.tests = nixosTests.keepassxc;
> +  passthru = {
> +    tests = nixosTests.keepassxc;

Isn't `tests` usually an attrset?

```suggestion
    tests = { inherit (nixosTests) keepassxc; };
```
