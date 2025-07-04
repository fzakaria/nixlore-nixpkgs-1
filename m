From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: fix several typos
Date: Fri, 04 Jul 2025 07:51:27 +0000
Message-ID: <422318.rc2184661187@nixpkgs.nixlore.dev>
In-Reply-To: <422318.patch.d779a7da4aa7@nixpkgs.nixlore.dev>
References: <422318@nixpkgs.nixlore.dev> <422318.patch.d779a7da4aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422318#discussion_r2184661187
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -305,7 +307,7 @@ rec {
>      => { a = 1; b = 3; }
>  
>      fix (extends (final: prev: { a = prev.a + 10; }) f)
> -    => { a = 11; b = 13; }
> +    => { a = 11; b = 3; }

This change is incorrect. `b` is defined as `final.a + 2` above, so the result will indeed be 13 here. I also confirmed this in repl.
