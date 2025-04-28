From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostunnel: fix darwin build, skip included vendor directory
Date: Mon, 28 Apr 2025 08:44:55 +0000
Message-ID: <402420.rc2063199158@nixpkgs.nixlore.dev>
In-Reply-To: <402420.patch.c27dd8a81571@nixpkgs.nixlore.dev>
References: <402420@nixpkgs.nixlore.dev> <402420.patch.c27dd8a81571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402420#discussion_r2063199158
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
> @@ -17,29 +19,31 @@ buildGoModule rec {
> [...]
> -    mv $sourceRoot/certstore $sourceRoot/vendor/ghostunnel/
> -  '';
> +  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +    apple-sdk_12
> +    (darwinMinVersionHook "12.0")
> +  ];
> +
> +  checkFlags = [ "-skip=^Test(ImportDelete|Signer|Certificate)(RSA|ECDSA|EC)$" ];

is it available for linux?
