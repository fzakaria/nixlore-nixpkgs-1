From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_solana-cli:_1.14.23_=E2=86=92_1.16.27?=
Date: Sun, 14 Jan 2024 12:41:26 +0000
Message-ID: <280788.rc1451726163@nixpkgs.nixlore.dev>
In-Reply-To: <280788.rc1451706860@nixpkgs.nixlore.dev>
References: <280788@nixpkgs.nixlore.dev> <280788.rc1451706860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280788#discussion_r1451726163
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/solana/default.nix b/pkgs/applications/blockchains/solana/default.nix
> @@ -59,6 +46,21 @@ rustPlatform.buildRustPackage rec {
> [...]
>    };
>  
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +
> +    outputHashes = {
> +      "crossbeam-epoch-0.9.5" = "sha256-Jf0RarsgJiXiZ+ddy0vp4jQ59J9m0k3sgXhWhCdhgws=";
> +      "ntapi-0.3.7" = "sha256-G6ZCsa3GWiI/FeGKiK9TWkmTxen7nwpXvm5FtjNtjWU=";

You could also use ``allowBuiltinFetchGit = true;`` but I prefer to have a exhaustive list

[You can see more details here](https://ryantm.github.io/nixpkgs/languages-frameworks/rust/)
