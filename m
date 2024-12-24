From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] fvm: init at 3.2.1
Date: Tue, 24 Dec 2024 00:23:19 +0000
Message-ID: <367700.rc1896227615@nixpkgs.nixlore.dev>
In-Reply-To: <367700.rc1896084509@nixpkgs.nixlore.dev>
References: <367700@nixpkgs.nixlore.dev> <367700.rc1896084509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367700#discussion_r1896227615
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

Nixpkgs assumes one would evaluate all nix code, generate all the derivations then start building.

With this, the eval phase would depend on a build and this is forbidden, and make stuff much slower.
