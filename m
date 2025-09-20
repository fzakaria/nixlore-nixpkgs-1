From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/misc/nixpkgs add setting nixpkgs.config.allowUnfreePackages = ["list" "of" "packages"]
Date: Sat, 20 Sep 2025 17:40:09 +0000
Message-ID: <396595.rc2365736547@nixpkgs.nixlore.dev>
In-Reply-To: <396595.rc2342049228@nixpkgs.nixlore.dev>
References: <396595@nixpkgs.nixlore.dev> <396595.rc2342049228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396595#discussion_r2365736547
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -20,6 +20,9 @@ let
>        rhs = optCall rhs_ { inherit pkgs; };
>      in
>      lib.recursiveUpdate lhs rhs
> +    // lib.optionalAttrs (lhs ? allowUnfreePackages) {

Well actually... I started adding some tests, and this does seems to be required to merge properly.
