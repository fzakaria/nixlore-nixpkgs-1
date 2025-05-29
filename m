From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixpkgs: build nixpkgs on staging and stable branches
Date: Thu, 29 May 2025 18:23:23 +0000
Message-ID: <412102.rc2114513086@nixpkgs.nixlore.dev>
In-Reply-To: <412102.patch.ef1077013b86@nixpkgs.nixlore.dev>
References: <412102@nixpkgs.nixlore.dev> <412102.patch.ef1077013b86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412102#discussion_r2114513086
X-GitHub-Login: philiptaron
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

This change isn't necessary, as I see it. Is that right?
