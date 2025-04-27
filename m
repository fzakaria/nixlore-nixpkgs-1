From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle-dependency-tree-diff: init at 1.2.1
Date: Sun, 27 Apr 2025 11:14:35 +0000
Message-ID: <394440.rc2062597125@nixpkgs.nixlore.dev>
In-Reply-To: <394440.rc2062386585@nixpkgs.nixlore.dev>
References: <394440@nixpkgs.nixlore.dev> <394440.rc2062386585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394440#discussion_r2062597125
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradle-dependency-tree-diff/package.nix b/pkgs/by-name/gr/gradle-dependency-tree-diff/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    makeBinaryWrapper
> +  ];
> +
> +  mitmCache = gradle.fetchDeps {
> +    inherit (finalAttrs) pname;
> +    data = ./deps.json;
> +  };
> +  __darwinAllowLocalNetworking = true;

This is from the Gradle packaging tutorial in tree:
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/gradle.section.md#building-a-gradle-package-building-a-gradle-package

> ```nix
>   ...
>   # this is required for using mitm-cache on Darwin
>   __darwinAllowLocalNetworking = true;
>   ...
> ```
