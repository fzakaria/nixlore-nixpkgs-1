From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 10 Jun 2025 21:31:46 +0000
Message-ID: <406740.rc2138800679@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2138800679
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/ingest_releases_file.nix b/pkgs/development/cuda-modules/_cuda/db/ingest_releases_file.nix
> @@ -0,0 +1,90 @@
> [...]
> +              let
> +                nextVersion =
> +                  version:
> +                  let
> +                    ints = map lib.toInt (lib.splitVersion version);
> +                    intsNext = lib.take (lib.length ints - 1) ints ++ [ (lib.last ints + 1) ];
> +                  in
> +                  lib.concatMapStringsSep "." toString intsNext;

```suggestion
                nextVersion =
                  version:
                  let
                    components = lib.splitVersion version;
                    componentsNext = lib.init components ++ [ (toString (lib.toInt (lib.last components) + 1)) ];
                  in
                  lib.concatStringsSep "." componentsNext;
```

You only need to convert the last component to an integer to do arithmetic to it.

Worth adding a note that this function assumes non-calendar versioning schemes where we can arbitrarily add one to the final version component.
