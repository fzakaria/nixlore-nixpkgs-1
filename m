From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailspin: Patch the test binary path for the integration tests
Date: Tue, 05 Nov 2024 12:24:46 +0000
Message-ID: <353457.rc1829263571@nixpkgs.nixlore.dev>
In-Reply-To: <353457.patch.bbd152f680a3@nixpkgs.nixlore.dev>
References: <353457@nixpkgs.nixlore.dev> <353457.patch.bbd152f680a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353457#discussion_r1829263571
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailspin/package.nix b/pkgs/by-name/ta/tailspin/package.nix
> @@ -16,6 +16,11 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoHash = "sha256-ohfza2ti7Ar/9TV/WoTL5g6CPaONrxtr7nW0qmLdB/8=";
>  
> +  postPatch = ''
> +    substituteInPlace tests/utils.rs --replace \

`--replace` by itself is deprecated. use `--replace-fail` for instance
