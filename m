From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixpkgs: build nixpkgs on staging and stable branches
Date: Thu, 29 May 2025 18:35:13 +0000
Message-ID: <412102.rc2114530342@nixpkgs.nixlore.dev>
In-Reply-To: <412102.rc2114513086@nixpkgs.nixlore.dev>
References: <412102@nixpkgs.nixlore.dev> <412102.rc2114513086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412102#discussion_r2114530342
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -1,6 +1,6 @@
>  {
> -  pkgs ? (import ./.. { }),
> +  pkgs ? (import ../ci { }).pkgs,
>    nixpkgs ? { },
>  }:
>  
> -pkgs.nixpkgs-manual.override { inherit nixpkgs; }
> +pkgs.callPackage ./doc-support/package.nix { inherit nixpkgs; }

I think this is the core of the change. If I do `pkgs.nixpkgs-manual`, then it will take the full manual, including contents, from the pinned nixpkgs. At least that's how I understand it. It seems like the `nixpkgs` that is passed in is only used to pick the version / revision, not any code.

So I need to call the local file, because then it will take the contents from this checkout, not the pin.
