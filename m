From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Mon, 11 Dec 2023 17:23:12 +0000
Message-ID: <270537.rc1422842998@nixpkgs.nixlore.dev>
In-Reply-To: <270537.rc1421847207@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.rc1421847207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1422842998
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -148,10 +159,131 @@ in
> [...]
> +  packagesFromDirectory =
> +    # Options.
> +    {
> +      # `pkgs.callPackage`
> +      #
> +      # Type:
> +      #   (Path | AttrSet -> a) -> AttrSet -> a
> +      callPackage

Just about everyone will want to use `callPackage` here, I don't think users should have to write a `path: pkgs.callPackage path {}` wrapper to use this. For special cases it's just as easy to go the other way (`path: _: import path`).
