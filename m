From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: package `nix-eval-jobs`
Date: Fri, 21 Mar 2025 23:27:32 +0000
Message-ID: <391402.rc2008471277@nixpkgs.nixlore.dev>
In-Reply-To: <391402.patch.89940769e359@nixpkgs.nixlore.dev>
References: <391402@nixpkgs.nixlore.dev> <391402.patch.89940769e359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391402#discussion_r2008471277
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix b/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix
> @@ -0,0 +1,57 @@
> [...]
> +    ninja
> +    # nlohmann_json can be only discovered via cmake files
> +    cmake
> +  ] ++ (lib.optional stdenv.cc.isClang [ clang-tools ]);
> +
> +  # point 'nix edit' and ofborg at the file that defines the attribute,
> +  # not this common file.
> +  pos = builtins.unsafeGetAttrPos "version" args;

oh gods. that's a special argument to mkDerivation that looks like it is supposed to land in drvAttrs but actually doesn't? that's some evil API design in mkDerivation.
