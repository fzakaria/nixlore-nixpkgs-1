From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fvm: init at 3.2.1
Date: Mon, 23 Dec 2024 20:01:41 +0000
Message-ID: <367700.rc1896084509@nixpkgs.nixlore.dev>
In-Reply-To: <367700@nixpkgs.nixlore.dev>
References: <367700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367700#discussion_r1896084509
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fv/fvm/package.nix b/pkgs/by-name/fv/fvm/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  version = "3.2.1";
> +  src = fetchFromGitHub {
> +    owner = "leoafarias";
> +    repo = pname;
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-i7sJRBrS5qyW8uGlx+zg+wDxsxgmolTMcikHyOzv3Bs=";
> +  };
> +  autoPubspecLock = "${src}/pubspec.lock";

This, AFAIK, is not allowed. That's called import from derivation and is basically when the eval step depends on a build step and this is not allowed in nixpkgs.

CI is also complaining that the file is not there.

IDK how it is the state now but in packages I mantained previously I had to save the lockfile converted to json along with the package.nix.
