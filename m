From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] testers.testBuildFailure': init
Date: Thu, 27 Feb 2025 17:57:46 +0000
Message-ID: <383511.rc1974087644@nixpkgs.nixlore.dev>
In-Reply-To: <383511.rc1972033332@nixpkgs.nixlore.dev>
References: <383511@nixpkgs.nixlore.dev> <383511.rc1972033332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383511#discussion_r1974087644
X-GitHub-Login: ConnorBaker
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

I wasn't able to get that working (`callPackage` seems to unconditionally replace `override`), but I did switch to using `callPackage` instead of `import` because it didn't make sense to be able to override the default values for the arguments for the unapplied function.
