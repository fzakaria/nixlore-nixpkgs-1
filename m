From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain*: Move dependencies of langchain-core to a common update script
Date: Tue, 17 Sep 2024 02:12:32 +0000
Message-ID: <342114.rc1762181439@nixpkgs.nixlore.dev>
In-Reply-To: <342114.rc1762175617@nixpkgs.nixlore.dev>
References: <342114@nixpkgs.nixlore.dev> <342114.rc1762175617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342114#discussion_r1762181439
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
> @@ -83,15 +83,25 @@ buildPythonPackage rec {
> [...]
>  
>        set -u -o pipefail +e
> +      # Common core
>        nix-update --commit --version-regex 'langchain-core==(.*)' python3Packages.langchain-core
>        nix-update --commit --version-regex 'langchain-text-splitters==(.*)' python3Packages.langchain-text-splitters
>        nix-update --commit --version-regex 'langchain==(.*)' python3Packages.langchain
>        nix-update --commit --version-regex 'langchain-community==(.*)' python3Packages.langchain-community
> +      nix-update --commit --version-regex 'langchain-text-splitters==(.*)' python3Packages.langchain-text-splitters

@natsukium thank you. Where's the 🤦🏻 emoji when I need it?
