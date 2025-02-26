From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] testers.testBuildFailure': init
Date: Wed, 26 Feb 2025 17:24:52 +0000
Message-ID: <383511.rc1972033332@nixpkgs.nixlore.dev>
In-Reply-To: <383511.patch.d2a0e52d0979@nixpkgs.nixlore.dev>
References: <383511@nixpkgs.nixlore.dev> <383511.patch.d2a0e52d0979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383511#discussion_r1972033332
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -34,6 +34,11 @@
>      ] ++ orig.args or ["-e" ../../stdenv/generic/source-stdenv.sh (orig.builder or ../../stdenv/generic/default-builder.sh)];
>    });
>  
> +  # See https://nixos.org/manual/nixpkgs/unstable/#tester-testBuildFailurePrime
> +  # or doc/build-helpers/testers.chapter.md
> +  # NOTE: Must be `import`-ed rather than `callPackage`-d to preserve the `override` attribute.
> +  testBuildFailure' = import ./testBuildFailurePrime { inherit lib stdenvNoCC testers; };

Would [`extendMkDerivation`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.customisation.extendMkDerivation) remove this inability to use `callPackage`?
