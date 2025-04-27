From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Sun, 27 Apr 2025 03:48:52 +0000
Message-ID: <397316.rc2061990884@nixpkgs.nixlore.dev>
In-Reply-To: <397316.rc2061911316@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.rc2061911316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2061990884
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -29,9 +50,9 @@ in
> [...]
>        };
>  
> -      domain = lib.mkOption {
> -        type = lib.types.str;
> -        description = "Domain name for rewrite";
> +      domains = lib.mkOption {
> +        type = lib.types.listOf lib.types.str;
> +        description = "Domain names for rewrite";

Oh good call! Done.
