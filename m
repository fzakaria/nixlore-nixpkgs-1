From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: fix CUDA build
Date: Thu, 26 Jun 2025 21:40:28 +0000
Message-ID: <419750.rc2170070177@nixpkgs.nixlore.dev>
In-Reply-To: <419750.rc2167959644@nixpkgs.nixlore.dev>
References: <419750@nixpkgs.nixlore.dev> <419750.rc2167959644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419750#discussion_r2170070177
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
> @@ -203,34 +279,102 @@ buildPythonPackage {
> [...]
> +
> +    # Scripts which provide test packages and implement test logic.
> +    testers.unit-tests = writeShellApplication {
> +      name = "warp-lang-unit-tests";
> +      runtimeInputs = [
> +        # Use the references from args
> +        (python.withPackages (_: [
> +          warp-lang

Yep! But, the Python wrappers around mkDerivation don't accept fixed-points or extensions as arguments, only plain attribute sets. That's why you don't see any called with `finalAttrs: { ... }` -- they mostly use `rec` (which effectively breaks overriding attributes).

There have been multiple attempts in the past to support this functionality (most recently with the introduction of `lib.customisation.extendMkDerivation`: #234651).

Unfortunately, that hasn't been adopted by the python packaging yet: see #379602 and #271387.

And so we wait...
