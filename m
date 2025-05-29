From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixpkgs: build nixpkgs on staging and stable branches
Date: Thu, 29 May 2025 18:38:42 +0000
Message-ID: <412102.rc2114535167@nixpkgs.nixlore.dev>
In-Reply-To: <412102.rc2114508870@nixpkgs.nixlore.dev>
References: <412102@nixpkgs.nixlore.dev> <412102.rc2114508870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412102#discussion_r2114535167
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix
> @@ -82,8 +82,8 @@ in
>    # CI jobs
>    lib-tests = import ../lib/tests/release.nix { inherit pkgs; };
>    manual-nixos = (import ../nixos/release.nix { }).manual.${system} or null;
> -  manual-nixpkgs = (import ../pkgs/top-level/release.nix { }).manual;
> -  manual-nixpkgs-tests = (import ../pkgs/top-level/release.nix { }).manual.tests;
> +  manual-nixpkgs = (import ../doc { });
> +  manual-nixpkgs-tests = (import ../doc { }).tests;

So, before this PR:

`ci/default.nix` -> `top-level/release.nix` -> `pkgs.nixpkgs-manual` (all-packages) -> `doc/doc-support/package.nix`. This means we are took the same path that release/hydra took.

With this PR:

`ci/default.nix` -> pinned nixpkgs -> `doc/default.nix` -> `doc/doc-support/package.nix`. Thus we are not doing the same as hydra anymore. We are splitting the content from the tools.

So there is no other way, we need to take a different path here, we can't go through release.
