From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mealie: add extraOptions to allow setting trusted proxies
Date: Tue, 27 May 2025 06:39:38 +0000
Message-ID: <408843.rc2108311015@nixpkgs.nixlore.dev>
In-Reply-To: <408843.patch.a7f40a2648fe@nixpkgs.nixlore.dev>
References: <408843@nixpkgs.nixlore.dev> <408843.patch.a7f40a2648fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408843#discussion_r2108311015
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -39,6 +39,15 @@ in
>        };
>      };
>  
> +    extraOptions = lib.mkOption {

I don't like that it's called `extraOptions` where it doesn't set an option but really an argument to the commandline of `gunicorn` specifically.
Idk the standard way of calling these options, but something like `gunicornArguments` can still sound better to my ear
