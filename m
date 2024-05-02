From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: add `withCheck` build to `passthru.tests`
Date: Thu, 02 May 2024 13:37:59 +0000
Message-ID: <305771.rc1587652877@nixpkgs.nixlore.dev>
In-Reply-To: <305771.patch.c76011440de9@nixpkgs.nixlore.dev>
References: <305771@nixpkgs.nixlore.dev> <305771.patch.c76011440de9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305771#discussion_r1587652877
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/bind/default.nix b/pkgs/servers/dns/bind/default.nix
> @@ -22,7 +22,7 @@
>  , gitUpdater
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: rec {

It's a bit odd to see a mix of fixpoint- and keyword-based recursion.  Would it make sense to drop the `rec` and have `src.url` and `meta.changelog` refer to `finalAttrs` instead?
