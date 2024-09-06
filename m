From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: devendor OpenSSL from Rust packages
Date: Fri, 06 Sep 2024 17:29:30 +0000
Message-ID: <339805.rc1747484414@nixpkgs.nixlore.dev>
In-Reply-To: <339805.rc1747159603@nixpkgs.nixlore.dev>
References: <339805@nixpkgs.nixlore.dev> <339805.rc1747159603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339805#discussion_r1747484414
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -84,6 +85,8 @@ rustPlatform.buildRustPackage rec {
>    LIGHTHOUSE_DEPOSIT_CONTRACT_SPEC_URL = "file://${depositContractSpec}";
>    LIGHTHOUSE_DEPOSIT_CONTRACT_TESTNET_URL = "file://${testnetDepositContractSpec}";
>  
> +  OPENSSL_NO_VENDOR = true;

That's the thing I don't understand about `env` — which variables go in it, since virtually everything is an environment variable? buildInputs is an environment variable but doesn't go in env. Is it special just because it's interpreted by Nix code?  So then what about variables that are interpreted by stdenv or hooks at build time? Do they go in env, even though that's basically an implementation detail, especially in the stdenv case?  Or is env just for variables that no Nix code, nor any hooks care about?
