From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 20:29:44 +0000
Message-ID: <406740.rc2124869454@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124869454
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/json.nix b/pkgs/development/cuda-modules/_cuda/db/json.nix
> @@ -0,0 +1,294 @@
> [...]
> +        license =
> +          let
> +            shortNames = lib.concatMapAttrs (
> +              pname: perSystem:
> +              let
> +                shortName = licenseOf pname perSystem;
> +              in
> +              lib.optionalAttrs (shortName != null) { ${shortName} = 1; }

```suggestion
              { ${shortName} = 1; }
```

Attribute sets with keys which evaluate to `null` are omitted.

```console
~> nix eval --expr 'let x = null; in { ${x} = 1; }'
{ }
```
