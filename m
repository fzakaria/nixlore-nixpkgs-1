From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.root: add Python package for root
Date: Tue, 24 Jun 2025 11:23:40 +0000
Message-ID: <418688.rc2163699886@nixpkgs.nixlore.dev>
In-Reply-To: <418688.rc2162621559@nixpkgs.nixlore.dev>
References: <418688@nixpkgs.nixlore.dev> <418688.rc2162621559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418688#discussion_r2163699886
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/root/default.nix b/pkgs/development/python-modules/root/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +buildPythonPackage rec {
> +  # ROOT builds the C++ libraries and CPython extensions in one package and
> +  # python versions must never be mixed
> +  passthru = {
> +    inherit unwrapped;
> +  };
> +
> +  inherit (unwrapped) name version meta;

After looking up the implementation of `buildPythonPackage` again, I realized that `buildPythonPackage { inherit (root) name; }` and `buildPythonPackage { inherit (root) pname version; }` results in the same `pyhon3Packages.root.name`. Still, it would be surprising if `python3Packages.root` doesn't have `pname`.

https://github.com/NixOS/nixpkgs/blob/master/pkgs%2Fdevelopment%2Finterpreters%2Fpython%2Fmk-python-derivation.nix#L275-L275
