From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostunnel: fix darwin build, skip included vendor directory
Date: Mon, 28 Apr 2025 14:52:55 +0000
Message-ID: <402420.rc2063842377@nixpkgs.nixlore.dev>
In-Reply-To: <402420.rc2063199158@nixpkgs.nixlore.dev>
References: <402420@nixpkgs.nixlore.dev> <402420.rc2063199158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402420#discussion_r2063842377
X-GitHub-Login: mjm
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

I added a comment clarifying that and why a platform check for skipping the tests isn't needed.
