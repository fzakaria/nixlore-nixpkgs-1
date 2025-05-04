From: "ivalery111" <ivalery111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Sun, 04 May 2025 07:32:45 +0000
Message-ID: <403862.rc2072543306@nixpkgs.nixlore.dev>
In-Reply-To: <403862.rc2072374306@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.rc2072374306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2072543306
X-GitHub-Login: ivalery111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  # Test invocation example:
> +  #   $ nix-build --attr pkgs.sobjectizer.passthru.tests.ping-pong-*
> +  passthru = {
> +    tests = {
> +      ping-pong-static = callPackage ./tests/ping-pong-static { };
> +      ping-pong-shared = callPackage ./tests/ping-pong-shared { };
> +    };

> Switching to `with{Static, Shared}` means you'll pass `sobjectizer.override { withStatic = true; };` and `sobjectizer.override { withShared = true; };` into these `callPackage` invocations

There's really no need for that anymore. Tests that running in `doCheck` is enough.
