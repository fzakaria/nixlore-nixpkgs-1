From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Fri, 28 Mar 2025 18:10:35 +0000
Message-ID: <394041.rc2019123047@nixpkgs.nixlore.dev>
In-Reply-To: <394041.rc2019100372@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.rc2019100372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019123047
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -439,6 +439,7 @@ self: super: builtins.intersectAttrs super {
>      dontCheck
>      enableSeparateBinOutput
>      (self.generateOptparseApplicativeCompletions [ "postgrest" ])
> +    (overrideCabal { passthru.tests = pkgs.nixosTests.postgrest; })

Nope, this has nothing to do with the `checkPhase`.

The PostgREST test suite is disabled anyway a few lines further up via `dontCheck` - because it needs a running PostgreSQL server.. and a lot more setup, which we currently only have in nix code (but not in the code published on hackage) upstream.

The passthru test is not part of the regular build, but must be explicitly asked for. You can build the PostgREST module's NixOS test either via `nix-build -A nixosTests.postgrest`... or via `nix-build -A postgrest.tests`. The latter is what this passthru does. It will be built in for example by ofborg, whenever somebody commits to nixpkgs with `postgrest: ...` prefix.
