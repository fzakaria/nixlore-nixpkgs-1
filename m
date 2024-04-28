From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: fix cross build
Date: Sun, 28 Apr 2024 16:19:02 +0000
Message-ID: <307496.rc1582229493@nixpkgs.nixlore.dev>
In-Reply-To: <307496.patch.c7a2a23394ba@nixpkgs.nixlore.dev>
References: <307496@nixpkgs.nixlore.dev> <307496.patch.c7a2a23394ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307496#discussion_r1582229493
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -90,6 +93,10 @@ buildPythonPackage rec {
>      rustc
>    ];
>  
> +  propagatedBuildInputs = [
> +    huggingface-hub

Could you please add this to `dependencies` instead of `propagatedBuildInputs`?
