From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dleyna: 0.7.0 -> 0.8.3
Date: Mon, 21 Apr 2025 15:56:17 +0000
Message-ID: <400157.rc2052647879@nixpkgs.nixlore.dev>
In-Reply-To: <400157.rc2052127913@nixpkgs.nixlore.dev>
References: <400157@nixpkgs.nixlore.dev> <400157.rc2052127913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400157#discussion_r2052647879
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dl/dleyna-core/package.nix b/pkgs/by-name/dl/dleyna-core/package.nix
> @@ -1,53 +0,0 @@
> [...]
> -
> -  nativeBuildInputs = [
> -    meson
> -    ninja
> -    pkg-config
> -  ];
> -
> -  propagatedBuildInputs = [

All dependencies transitively listed in `Requires` field of a `.pc` file need to be on `PKG_CONFIG_PATH` or for the dependency defined by that `.pc` file to be found.

We typically add them to `propagatedBuildInputs` so that we do not need to add those transitive dependencies to `buildInputs` each dependent of the `.pc` file.

Though it looks like there are no dependents for the dleyna `.pc` files so perhaps the point is moot:

https://codesearch.debian.net/search?q=dleyna-core-1.0&literal=1
https://codesearch.debian.net/search?q=dleyna-renderer-service-1.0&literal=1
https://codesearch.debian.net/search?q=dleyna-server-service-1.0&literal=1
