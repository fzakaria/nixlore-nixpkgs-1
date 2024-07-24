From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librime: reduce bundled dependencies
Date: Wed, 24 Jul 2024 05:24:21 +0000
Message-ID: <289945.rc1689155810@nixpkgs.nixlore.dev>
In-Reply-To: <289945.patch.3bb588578735@nixpkgs.nixlore.dev>
References: <289945@nixpkgs.nixlore.dev> <289945.patch.3bb588578735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289945#discussion_r1689155810
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librime/default.nix b/pkgs/development/libraries/librime/default.nix
> @@ -20,13 +20,25 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-tflWBfH1+1AFvkq0A6mgsKl+jq6m5c83GA56LWxdnlw=";
>    };
>  
> -  nativeBuildInputs = [ cmake pkg-config ];
> +  nativeBuildInputs = [ cmake pkg-config utf8cpp ];

Semantically, `utf8cpp` should be put in `buildInputs`.
