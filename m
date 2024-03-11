From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: avoid top-level `with ...;` in lib/kernel.nix
Date: Mon, 11 Mar 2024 18:22:50 +0000
Message-ID: <295007.rc1520234277@nixpkgs.nixlore.dev>
In-Reply-To: <295007.rc1520195930@nixpkgs.nixlore.dev>
References: <295007@nixpkgs.nixlore.dev> <295007.rc1520195930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295007#discussion_r1520234277
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/kernel.nix b/lib/kernel.nix
> @@ -1,6 +1,14 @@
>  { lib }:
>  
> -with lib;
> +let
> +  inherit (lib)
> +    mkIf
> +    optional

Dang it, I usually catch these. [My script](https://gist.github.com/philiptaron/87b5889efb90d0a35809669d1d3d8816) produces false positives like this, but (thankfully) not false negatives, which would be much worse. `version` was also one of these.
