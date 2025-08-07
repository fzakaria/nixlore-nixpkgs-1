From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia.withPackages: fix transitive weak-deps resolving
Date: Thu, 07 Aug 2025 22:41:31 +0000
Message-ID: <278602.c3166046446@nixpkgs.nixlore.dev>
In-Reply-To: <278602@nixpkgs.nixlore.dev>
References: <278602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278602#issuecomment-3166046446
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm Hi, thanks for the contribution. However, I am not sure proactively adding weak dependencies is good as it seems to increase the possibilities for version conflict (especially for `julia.withPackages` we cannot specify package versions easily).

For example,
```julia.withPackages ["Optimization" "OptimizationOptimJL"]```
leads to
```
Resolving Julia packages with the following inputs
Julia: /nix/store/6m6cjrrxwpcjvpb9g7zra969ksb0krdd-julia-1.11.6
Registry: /nix/store/f1yp606z6h176kg1a6xyv9j5ccqh20hw-source
     Copying registry from `/nix/store/f1yp606z6h176kg1a6xyv9j5ccqh20hw-source`
      Copied registry `General` to `~/.julia/registries/General`
Resolving packages: Optimization OptimizationOptimJL
Package overrides: 
Dict{String, String}()
   Resolving package versions...
Found weak dependencies: Any["MonteCarloMeasurements", "CUDA", "IntervalSets", "CUDSS", "StructArrays", "FastBroadcast", "AxisKeys", "PDMats", "EnzymeCore", "Measurements", "Symbolics", "REPL", "ReverseDiff", "PyCall", "BandedMatrices", "Makie", "Tracker", "ChangesOfVariables", "ModelingToolkit", "ChainRules", "Enzyme", "PythonCall", "Unitful", "StaticArrays", "RCall", "Zygote", "PartialFunctions", "ChainRulesCore", "MathOptInterface", "BlockBandedMatrices", "SparseDiffTools"]
   Resolving package versions...
Found weak dependencies: Any["SpeedMapping", "MPI", "CovarianceEstimation", "SIAMFANLEquations", "LazyStack", "Sundials", "BaseType", "Diffractor", "AMDGPU", "FastAlmostBandedMatrices", "KrylovKit", "Juno", "FastDifferentiation", "FiniteDifferences", "GeneralizedGenerated", "FixedPointAcceleration", "ScientificTypes", "cuDNN", "LuxCore", "ArrowTypes", "IterativeSolvers", "SymPy", "NLSolvers", "MINPACK", "Groebner", "Distances", "DeepDiffs", "Metal", "BlockDiagonals", "OrdinaryDiffEq", "Tapir", "BifurcationKit", "SymEngine", "HYPRE", "DensityInterface", "NLsolve", "Pardiso", "FastLevenbergMarquardt", "LeastSquaresOptim", "PolyesterForwardDiff"]
   Resolving package versions...
ERROR: Unsatisfiable requirements detected for package BlockArrays [8e7c35d0]:
 BlockArrays [8e7c35d0] log:
 ├─possible versions are: 0.4.1 - 1.1.0 or uninstalled
 ├─restricted by compatibility requirements with BifurcationKit [0f109fa4] to versions: 0.12.0 - 0.16.43
 │ └─BifurcationKit [0f109fa4] log:
 │   ├─possible versions are: 0.1.0 - 0.3.5 or uninstalled
 │   ├─restricted to versions * by an explicit requirement, leaving only versions: 0.1.0 - 0.3.5
 │   ├─restricted by compatibility requirements with StructArrays [09ab397b] to versions: [0.1.0 - 0.1.1, 0.2.6 - 0.3.5] or uninstalled, leaving only versions: [0.1.0 - 0.1.1, 0.2.6 - 0.3.5]
 │   │ └─StructArrays [09ab397b] log:
 │   │   ├─possible versions are: 0.0.1 - 0.6.18 or uninstalled
 │   │   └─restricted to versions 0.6.18 by an explicit requirement, leaving only versions: 0.6.18
 │   └─restricted by compatibility requirements with ModelingToolkit [961ee093] to versions: 0.3.0 - 0.3.5 or uninstalled, leaving only versions: 0.3.0 - 0.3.5
 │     └─ModelingToolkit [961ee093] log:
 │       ├─possible versions are: 0.0.1 - 9.22.0 or uninstalled
 │       └─restricted to versions 9.22.0 by an explicit requirement, leaving only versions: 9.22.0
 └─restricted by compatibility requirements with BlockBandedMatrices [ffab5731] to versions: 1.0.0 - 1.1.0 — no versions left
   └─BlockBandedMatrices [ffab5731] log:
     ├─possible versions are: 0.2.0 - 0.13.1 or uninstalled
     └─restricted to versions 0.13.1 by an explicit requirement, leaving only versions: 0.13.1
```
which seems to be caused by version conflict between transitive weak dependencies.
