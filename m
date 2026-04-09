From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] justStaticExecutables: Forbid references to GHC
Date: Thu, 09 Apr 2026 20:41:48 +0000
Message-ID: <304352.rc3060537993@nixpkgs.nixlore.dev>
In-Reply-To: <304352.patch.9e9a2f26b4d5@nixpkgs.nixlore.dev>
References: <304352@nixpkgs.nixlore.dev> <304352.patch.9e9a2f26b4d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304352#discussion_r3060537993
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -682,7 +704,7 @@ stdenv.mkDerivation ({
>  
>    passthru = passthru // rec {
>  
> -    inherit pname version;
> +    inherit pname version disallowGhcReference;

Why did we add it to passthru?
