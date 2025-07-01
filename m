From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Tue, 01 Jul 2025 10:15:09 +0000
Message-ID: <403839.rc2177116162@nixpkgs.nixlore.dev>
In-Reply-To: <403839.rc2146805694@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.rc2146805694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2177116162
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -358,12 +358,30 @@ let
> [...]
> +                      specialArgs
> +                      ;
> +                    _class = class;
> +                  }
> +                  // specialArgs
> +                );
> +          in
> +          collected.graph;

It is possible to factor out a function that does this for both call sites:
``# A non-memoized call to `collectModules` ``
`doCollect = {}: collectModules ...;` (where `...` represents all current arguments)
and then
`collected = doCollect {};` in both call sites.
