From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] live555: fix cross compilation
Date: Tue, 30 Apr 2024 12:04:28 +0000
Message-ID: <307834.rc1584685435@nixpkgs.nixlore.dev>
In-Reply-To: <307834.rc1584680471@nixpkgs.nixlore.dev>
References: <307834@nixpkgs.nixlore.dev> <307834.rc1584680471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307834#discussion_r1584685435
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/live555/package.nix b/pkgs/by-name/li/live555/package.nix
> @@ -78,8 +78,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "C_COMPILER=$(CC)"
> +    "CPLUSPLUS_COMPILER=$(CXX)"
> +    "LIBRARY_LINK=$(AR) cr "
> +    "LINK=$(CXX) -o "
>    ];
>  
> +  # required for whitespaces in makeFlags
> +  __structuredAttrs = true;

https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-structuredAttrs
