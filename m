From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add two MCP servers for use with the Lean proof assistant
Date: Sun, 06 Jul 2025 07:46:13 +0000
Message-ID: <422796.rc2188087005@nixpkgs.nixlore.dev>
In-Reply-To: <422796.patch.6baae1d7eed1@nixpkgs.nixlore.dev>
References: <422796@nixpkgs.nixlore.dev> <422796.patch.6baae1d7eed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422796#discussion_r2188087005
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leanexplore/package.nix b/pkgs/by-name/le/leanexplore/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  openai-agents =
> +    (callPackage ../../op/openai-agents/package.nix {
> +      inherit python3;
> +    }).overridePythonAttrs
> +      (old: {
> +        dependencies = map (dep: if dep.pname or "" == "mcp" then mcp else dep) old.dependencies;
> +        dontCheckRuntimeDeps = true;
> +      });

1. It's already exposed in `pkgs`
2. Why override?
