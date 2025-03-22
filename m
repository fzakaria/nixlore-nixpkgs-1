From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: package `nix-eval-jobs`
Date: Sat, 22 Mar 2025 00:32:48 +0000
Message-ID: <391402.rc2008510324@nixpkgs.nixlore.dev>
In-Reply-To: <391402.rc2008471277@nixpkgs.nixlore.dev>
References: <391402@nixpkgs.nixlore.dev> <391402.rc2008471277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391402#discussion_r2008510324
X-GitHub-Login: 9999years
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

tbh i assumed you wrote it from the comment but it appears to be a @RaitoBezarius special from #310194
