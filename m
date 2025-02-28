From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Fri, 28 Feb 2025 23:39:50 +0000
Message-ID: <385143.rc1976121018@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc1973368015@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc1973368015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1976121018
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -882,6 +882,13 @@ rec {
> [...]
>  
> +    overlayType = lib.mkOptionType {
> +      name = "nixpkgs-overlay";
> +      description = "nixpkgs overlay";
> +      check = lib.isFunction;
> +      merge = lib.mergeOneOption;
> +    };
> +

Thank you! Fixed :)
