From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.64 -> 3.1.73
Date: Fri, 29 Nov 2024 15:38:12 +0000
Message-ID: <343743.rc1863698533@nixpkgs.nixlore.dev>
In-Reply-To: <343743.rc1855247977@nixpkgs.nixlore.dev>
References: <343743@nixpkgs.nixlore.dev> <343743.rc1855247977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343743#discussion_r1863698533
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
> @@ -1,53 +1,61 @@
> [...]
> +    version = "119";
> +
> +    src = fetchFromGitHub {
> +      owner = "WebAssembly";
> +      repo = "binaryen";
> +      rev = "version_${version}";
> +      hash = "sha256-JYXtN3CW4qm/nnjGRvv3GxQ0x9O9wHtNYQLqHIYTTOA=";
> +    };

Given a lack of information on my part about why this simpler fix failed, I'm inclined to rework using the method proposed earlier. I'm always open to revise to something that handles the submodules more gracefully, but this has been broken long enough that it'd be great to see this resolved.
