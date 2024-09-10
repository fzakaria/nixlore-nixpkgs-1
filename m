From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: devendor OpenSSL from Rust packages
Date: Tue, 10 Sep 2024 14:07:21 +0000
Message-ID: <339805.rc1752055156@nixpkgs.nixlore.dev>
In-Reply-To: <339805.rc1747159603@nixpkgs.nixlore.dev>
References: <339805@nixpkgs.nixlore.dev> <339805.rc1747159603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339805#discussion_r1752055156
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -84,6 +85,8 @@ rustPlatform.buildRustPackage rec {
>    LIGHTHOUSE_DEPOSIT_CONTRACT_SPEC_URL = "file://${depositContractSpec}";
>    LIGHTHOUSE_DEPOSIT_CONTRACT_TESTNET_URL = "file://${testnetDepositContractSpec}";
>  
> +  OPENSSL_NO_VENDOR = true;

I think they are different in a structured attributes world, e.g. `env` has to contain valid environment variable contents rather than arbitrary structured data. (They might also get processed in different ways?)
