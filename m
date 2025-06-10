From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add CUDA contributing section
Date: Tue, 10 Jun 2025 11:17:04 +0000
Message-ID: <414612.rc2137625627@nixpkgs.nixlore.dev>
In-Reply-To: <414612.patch.be7e126e474c@nixpkgs.nixlore.dev>
References: <414612@nixpkgs.nixlore.dev> <414612.patch.be7e126e474c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414612#discussion_r2137625627
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -241,6 +243,143 @@ stdenv.mkDerivation {
> [...]
> +      all =
> +        runCommand "magma-tests-all"
> +          {
> +            __structuredAttrs = true;
> +            strictDeps = true;
> +            nativeBuildInputs = [ finalAttrs.passthru.testers.all ];
> +            requiredSystemFeatures = lib.optionals cudaSupport [ "cuda" ];
> +          }

So far the convention has been to put "testers" ("tester scripts") into `passthru.tests` because they can be built by ofborg, and to nest the actual runtime "tests" as `passthru.gpuCheck` attributes of derivations (whether top-level derivations or their `passthru.tests`-testers, i.e. at `passthru.tests.<name>.gpuCheck`) because they could not be _evaluated_ by Ofborg, leading to Ofborg discarding the entire `passthru.tests` attrset.

This was arguably a very retarded convention, mostly imposed by an unfortunate situation with Ofborg's treatment of unsupported system features and of unfree derivations, and may even no longer be relevant.

That's essentially the reason I was hesitant with adding public documentation for this "convention".

Currently, the "convention" is encoded by the implementation in `pkgs/development/cuda-modules/packages/writeGpuTestPython.nix`. Before there's public documentation, I think there should be a counterpart to `writeGpuTest*` which does the job of traversing the pkgs tree and collecting all `gpuCheck`s with given system features. The documentation then should clearly distinguish between internal details that may change at any time and the smallest public interface
