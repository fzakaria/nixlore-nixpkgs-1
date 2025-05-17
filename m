From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Sat, 17 May 2025 19:53:46 +0000
Message-ID: <385960.rc2094198187@nixpkgs.nixlore.dev>
In-Reply-To: <385960.patch.38a823246126@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.patch.38a823246126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2094198187
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/isDeclaredArray/package.nix b/pkgs/build-support/setup-hooks/arrayUtilities/isDeclaredArray/package.nix
> @@ -0,0 +1,13 @@
> [...]
> +  makeSetupHook,
> +}:
> +makeSetupHook {
> +  name = "isDeclaredArray";
> +  passthru.tests = callPackages ./tests.nix { };
> +  meta = {
> +    description = "Tests if an array is declared";
> +    maintainers = [ lib.maintainers.connorbaker ];

Unfortunately, with our current maintainer / CI logic, this won't get you far in terms of notifications. So changes to the bash or test file - you will not be notified.

I'd suggest to add a single entry for `arrayUtilities` for you in OWNERS instead of adding a maintainer everywhere.
