From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Sun, 15 Dec 2024 13:18:54 +0000
Message-ID: <364975.rc1885702339@nixpkgs.nixlore.dev>
In-Reply-To: <364975.rc1885070850@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.rc1885070850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1885702339
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dirstack/package.nix b/pkgs/by-name/di/dirstack/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    license = licenses.mit;
> +  };
> +  pkg = rustPlatform.buildRustPackage {
> +    inherit meta src;
> +    pname = "dirStack";
> +    version = "1.0.0";
> +    propagatedBuildInputs = [ fzf ];
> +    cargoLock.lockFile = "${src}/Cargo.lock";

lockFile is specifically used for lock files we have vendored inside Nixpkgs for whatever reason (upstream's lockfile is missing/wrong/outdated/etc) — if you're using a lock file from the package itself, just use cargoHash.

(Also, I think using lockFile like this will introduce an import-from-derivation (IFD), which is not permitted in Nixpkgs, so there's really no reason to do this)
