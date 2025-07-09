From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update Nvidia/Mellanox Packages 2025-06-07
Date: Wed, 09 Jul 2025 09:59:47 +0000
Message-ID: <423129.rc2194600555@nixpkgs.nixlore.dev>
In-Reply-To: <423129.rc2192820180@nixpkgs.nixlore.dev>
References: <423129@nixpkgs.nixlore.dev> <423129.rc2192820180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423129#discussion_r2194600555
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bf/bfscripts/package.nix b/pkgs/by-name/bf/bfscripts/package.nix
> @@ -36,19 +38,24 @@ let
> [...]
>    buildInputs = [
>      python3
>    ];
>  
> +  nativeBuildInputs = [
> +    git
> +    rpm
> +  ];

In the current revision, these tools are only used to gather a list of files (git) and metadata (rpmspec from rpm), which are not used in our build. I'd like to keep it nevertheless, as I don't like to check every new version to stay like this.
