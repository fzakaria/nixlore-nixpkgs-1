From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.warp-lang: fix CUDA build
Date: Thu, 26 Jun 2025 02:29:51 +0000
Message-ID: <419750.rc2167975171@nixpkgs.nixlore.dev>
In-Reply-To: <419750.patch.e5d0d6ca5761@nixpkgs.nixlore.dev>
References: <419750@nixpkgs.nixlore.dev> <419750.patch.e5d0d6ca5761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419750#discussion_r2167975171
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
> @@ -203,34 +279,102 @@ buildPythonPackage {
> [...]
> +              # Make sure the warp-lang provided through callPackage is replaced with the override we're making.
> +              warp-lang = warp-lang';
> +            };
> +          in
> +          runCommand name
> +            {
> +              nativeBuildInputs = [
> +                warp-lang'.passthru.testers.unit-tests

```suggestion
                finalAttrs.finalPackage.passthru.testers.unit-tests
```
