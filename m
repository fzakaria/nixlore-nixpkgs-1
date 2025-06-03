From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 21:20:15 +0000
Message-ID: <406740.rc2124948172@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124948172
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/lib/db.nix b/pkgs/development/cuda-modules/_cuda/lib/db.nix
> @@ -0,0 +1,200 @@
> [...]
> +
> +    let
> +      # Vendor temporarily for REPL usage
> +      mkVersionedPackageName =
> +        name: version: name + "_" + lib.replaceStrings [ "." ] [ "_" ] (lib.versions.majorMinor version);
> +
> +      # ∷ Maybe T → T → T
> +      maybeOr = maybe: default: if maybe != null then maybe else default;

Consider bringing `maybeOr`, `listOr`, and friends into cudaLib! They're used throughout and seem like a common enough pattern that it would make sense to centralize and document them.

It seems to me to be fairly general:

```nix
# :: a -> b -> a | b
maybeOr = maybe: default: if maybe == null || maybe == [ ] || maybe == { } then default else maybe
```
