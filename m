From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cup-docker{,-noserver}: init at 3.4.0
Date: Thu, 10 Jul 2025 01:06:15 +0000
Message-ID: <412710.rc2196283159@nixpkgs.nixlore.dev>
In-Reply-To: <412710.patch.c0d1b27c519b@nixpkgs.nixlore.dev>
References: <412710@nixpkgs.nixlore.dev> <412710.patch.c0d1b27c519b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412710#discussion_r2196283159
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +  version = "3.4.0";
> +  src = fetchFromGitHub {
> +    owner = "sergi0g";
> +    repo = "cup";
> +    tag = "v${version}";
> +    hash = "sha256-ciH3t2L2eJhk1+JXTqEJSuHve8OuVod7AuQ3iFWmKRE=";
> +  };
> +  web = stdenvNoCC.mkDerivation (finalAttrs: {

Wherever you may or may not have copied this from, this is a bad FOD.

Builders like this are supposed to be multistaged. One FOD for downloading the files needed (node_modules) and then a regular input addressed derivation that depends on the FOD and other dependencies to build the actual thing.

Your approach here will inevitably break, but nobody will notice it because it's a FOD cached by cache.nixos.org.
