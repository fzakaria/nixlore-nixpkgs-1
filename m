From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] styluslabs-write: init at 2024-10-12
Date: Wed, 09 Oct 2024 12:27:08 +0000
Message-ID: <346463.rc1793431009@nixpkgs.nixlore.dev>
In-Reply-To: <346463.rc1792483432@nixpkgs.nixlore.dev>
References: <346463@nixpkgs.nixlore.dev> <346463.rc1792483432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346463#discussion_r1793431009
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styluslabs-write/package.nix b/pkgs/by-name/st/styluslabs-write/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    hash = "sha256-/IYI/trC14IBYtYn9LkjNrMZoCn6jtQIgq0ZqnsLISs=";
> +    fetchSubmodules = true;
> +  };
> +
> +  patches = [ ./sdl2_link_dynamic.patch ];
> +
> +  preBuild = ''
> +    pushd syncscribble

`sourceRoot` does not work because the `syncscribble/Makefile` needs access to the sibling directories (aka the git submodules).
These statically linked dependencies are also under different licences (mostly MIT), should I set the licence field to multiple values as [done here](https://github.com/NixOS/nixpkgs/blob/e186dd1a34be7a76c6e2c038ab4b759faec32d5d/pkgs/games/shipwright/default.nix#L192)?
