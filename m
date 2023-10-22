From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: ASM/AES-NI/SP Math support; easier variant override
Date: Sun, 22 Oct 2023 22:12:22 +0000
Message-ID: <262594.rc1367977730@nixpkgs.nixlore.dev>
In-Reply-To: <262594.patch.3d808c4aa3e7@nixpkgs.nixlore.dev>
References: <262594@nixpkgs.nixlore.dev> <262594.patch.3d808c4aa3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262594#discussion_r1367977730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -5,37 +5,55 @@
> [...]
>    version = "5.6.3";
>  
>    src = fetchFromGitHub {
>      owner = "wolfSSL";
>      repo = "wolfssl";
> -    rev = "refs/tags/v${version}-stable";
> +    rev = "refs/tags/v${finalAttrs.version}-stable";
>      hash = "sha256-UN4zs+Rxh/bsLD1BQA+f1YN/UOJ6OB2HduhoetEp10Y=";

using finalAttrs here will only hide when the FOD is invalid for the current version
