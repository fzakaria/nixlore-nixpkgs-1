From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: 1.4.3 -> 1.4.4
Date: Sun, 06 Jul 2025 10:49:41 +0000
Message-ID: <422218.rc2188160886@nixpkgs.nixlore.dev>
In-Reply-To: <422218.patch.2729d95aa413@nixpkgs.nixlore.dev>
References: <422218@nixpkgs.nixlore.dev> <422218.patch.2729d95aa413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422218#discussion_r2188160886
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/btop/package.nix b/pkgs/by-name/bt/btop/package.nix
> @@ -38,6 +38,10 @@ stdenv.mkDerivation rec {
>  
>    installFlags = [ "PREFIX=$(out)" ];
>  
> +  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
> +    "-DBTOP_LTO=OFF"
> +  ];

```suggestion
  cmakeFlags = [
    (lib.cmakeBool "BTOP_LTO" (!stdenv.hostPlatform.isDarwin))
  ];
```
