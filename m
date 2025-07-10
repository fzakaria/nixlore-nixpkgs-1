From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wuffs: init at 0.4.0-alpha.9
Date: Thu, 10 Jul 2025 20:34:41 +0000
Message-ID: <424125.rc2198672327@nixpkgs.nixlore.dev>
In-Reply-To: <424125.rc2198546433@nixpkgs.nixlore.dev>
References: <424125@nixpkgs.nixlore.dev> <424125.rc2198546433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424125#discussion_r2198672327
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wu/wuffs/package.nix b/pkgs/by-name/wu/wuffs/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  testers,
> +}:
> +let
> +  compiler =
> +    if stdenv.cc.isClang then
> +      "clang"
> +    else if stdenv.cc.isGNU then
> +      "gcc"

With `overrideCC` you can craft a stdenv with any C compiler you desire. 

Within Nixpkgs itself the others that are supported are Arocc and Zig
