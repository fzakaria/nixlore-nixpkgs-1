From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: ASM/AES-NI/SP Math support; easier variant override
Date: Mon, 23 Oct 2023 21:56:18 +0000
Message-ID: <262594.rc1369304032@nixpkgs.nixlore.dev>
In-Reply-To: <262594.rc1369267868@nixpkgs.nixlore.dev>
References: <262594@nixpkgs.nixlore.dev> <262594.rc1369267868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262594#discussion_r1369304032
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -5,37 +5,63 @@
> [...]
> +  pname = "wolfssl-${variant}";
>    version = "5.6.3";
>  
>    src = fetchFromGitHub {
>      owner = "wolfSSL";
>      repo = "wolfssl";
> -    rev = "refs/tags/v${version}-stable";
> +    rev = "refs/tags/v5.6.3-stable";

Yeah, there's no harm in using `finalAttrs` it's just not a complete solution because nothing will ever be able to sort out the hash situation.
