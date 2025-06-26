From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: fix CUDA build
Date: Thu, 26 Jun 2025 02:20:08 +0000
Message-ID: <419750.rc2167959644@nixpkgs.nixlore.dev>
In-Reply-To: <419750.patch.e5d0d6ca5761@nixpkgs.nixlore.dev>
References: <419750@nixpkgs.nixlore.dev> <419750.patch.e5d0d6ca5761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419750#discussion_r2167959644
X-GitHub-Login: yzx9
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

It’s good practice not to reference the package itself directly, as the test should respect overrides.

```suggestion
          finalAttrs.finalPackage
```
