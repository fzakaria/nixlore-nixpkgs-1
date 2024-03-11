From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: assert coreCompression -> !purgeNixReferences
Date: Mon, 11 Mar 2024 04:44:16 +0000
Message-ID: <292691.rc1519151877@nixpkgs.nixlore.dev>
In-Reply-To: <292691.patch.3349c41fe4a7@nixpkgs.nixlore.dev>
References: <292691@nixpkgs.nixlore.dev> <292691.patch.3349c41fe4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292691#discussion_r1519151877
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
> @@ -94,7 +94,14 @@ stdenv.mkDerivation (self: rec {
> [...]
>      ]
>    );
> -  buildInputs = lib.optionals coreCompression [ zstd ];
> +  buildInputs = lib.optionals coreCompression (
> +    # Declare at the point of actual use in case the caller wants to override
> +    # buildInputs to sidestep this.
> +    assert lib.assertMsg (!purgeNixReferences) ''
> +      Cannot enable coreCompression when purging Nix references, because compression requires linking in zlib

```suggestion
      Cannot enable coreCompression when purging Nix references, because compression requires linking in zstd
```
