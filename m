From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nlopt: fix build, python3Packages.nlopt: init, nlopt: 2.7.1 -> 2.10.0
Date: Mon, 07 Apr 2025 20:11:17 +0000
Message-ID: <392544.rc2031940662@nixpkgs.nixlore.dev>
In-Reply-To: <392544.patch.43a09052f125@nixpkgs.nixlore.dev>
References: <392544@nixpkgs.nixlore.dev> <392544.patch.43a09052f125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392544#discussion_r2031940662
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nlopt/default.nix b/pkgs/development/libraries/nlopt/default.nix
> @@ -2,50 +2,148 @@
> [...]
> +
> +  # Python bindings depend on numpy at import time.
> +  propagatedBuildInputs = lib.optional withPython python3Packages.numpy;
> +
> +  separateDebugInfo = true;
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=RelWithDebInfo"

nit:
```suggestion
    "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "RelWithDebInfo")
```
For the other non-bool flags too
