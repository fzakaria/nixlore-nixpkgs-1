From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.64 -> 3.1.73
Date: Fri, 29 Nov 2024 16:14:31 +0000
Message-ID: <343743.rc1863736379@nixpkgs.nixlore.dev>
In-Reply-To: <343743.rc1855247977@nixpkgs.nixlore.dev>
References: <343743@nixpkgs.nixlore.dev> <343743.rc1855247977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343743#discussion_r1863736379
X-GitHub-Login: wirew0rm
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

tried to look into it last week, but didn't get to the root of it. I assume that pulling the submodules also pulls in other dependencies overriding their correctly packaged counterparts with the upstream version that get's confused by nix specialties.
I can also try to run nixpkgs-review later.
