From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-branchless: fix tests with Git > 2.44.0
Date: Sat, 23 Mar 2024 21:11:12 +0000
Message-ID: <298309.rc1536692918@nixpkgs.nixlore.dev>
In-Reply-To: <298309.patch.91753acc4fc1@nixpkgs.nixlore.dev>
References: <298309@nixpkgs.nixlore.dev> <298309.patch.91753acc4fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298309#discussion_r1536692918
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-branchless/default.nix b/pkgs/applications/version-management/git-branchless/default.nix
> @@ -23,6 +24,18 @@ rustPlatform.buildRustPackage rec {
> [...]
>  
> +  patches = [
> +    # Fix tests with Git 2.44.0+
> +    (fetchpatch {
> +      url = "https://github.com/arxanas/git-branchless/pull/1245.patch";
> +      hash = "sha256-gBm0A478Uhg9IQVLQppvIeTa8s1yHUMddxiUbpHUvGw=";
> +    })
> +    (fetchpatch {

How about adding a comment for this patch too? (even if it's the same comment)
