From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sat, 14 Jun 2025 10:10:45 +0000
Message-ID: <403839.rc2146807754@nixpkgs.nixlore.dev>
In-Reply-To: <403839.rc2134748897@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.rc2134748897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2146807754
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -483,44 +511,44 @@ let
> [...]
>          in
>          map (attrs: attrs.module) (genericClosure {
> -          startSet = keyFilter modules;
> +          startSet = keyFilter structuredModules;
>            operator = attrs: keyFilter attrs.modules;
>          });
>  
> +      mkGraph =

Applied. BTW that's good education for me.
