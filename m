From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spire: move to finalAttrs pattern and enable tests
Date: Fri, 20 Jun 2025 14:56:25 +0000
Message-ID: <418263.rc2159166615@nixpkgs.nixlore.dev>
In-Reply-To: <418263.patch.d1da9cce7caa@nixpkgs.nixlore.dev>
References: <418263@nixpkgs.nixlore.dev> <418263.patch.d1da9cce7caa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418263#discussion_r2159166615
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spire/package.nix b/pkgs/by-name/sp/spire/package.nix
> @@ -17,17 +17,48 @@ buildGoModule rec {
> [...]
> +    # remove test files which reference github.com/google/go-tpm-tools/simulator
> +    # since it requires cgo and some missing header files
> +    rm -rf test/tpmsimulator pkg/server/plugin/nodeattestor/tpmdevid/devid_test.go
> +
> +    # unset to run all tests
> +    unset subPackages
> +  '';
> +

```suggestion

  __darwinAllowLocalNetworking = true;

```
