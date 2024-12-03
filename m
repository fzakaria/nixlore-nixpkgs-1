From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] julia_110{,-bin}: 1.10.4 -> 1.10.8
Date: Tue, 03 Dec 2024 23:13:02 +0000
Message-ID: <361201.c2515770253@nixpkgs.nixlore.dev>
In-Reply-To: <361201@nixpkgs.nixlore.dev>
References: <361201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361201#issuecomment-2515770253
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I wanted to run the julia.withPackages tests but I ran into a problem in the check phase of `julia-bin-1.10.7`:

```
       > The global RNG seed was 0x93690267f30d697b4000d0323f78fd24.
       >
       > Error in testset LinearAlgebra/blas:
       > Test Failed at /nix/store/rglc4g306vagny8pdn7581kdxpi409aw-julia-bin-1.10.7/share/julia/stdlib/v1.10/LinearAlgebra/test/blas.jl:712
       >   Expression: BLAS.axpy!(α, a, copy(b)) ≈ α * a + b
       >    Evaluated: ComplexF64[1.9330187934128453 - 8.970730564994865im, -0.6963896877405945 + 0.8611170231579576im, -0.6963896877405945 + 0.8611170231579576im, -0.6963896877405945 + 0.8611170231579576im, -0.6963896877405945 + 0.8611170231579576im, -0.6963896877405945 + 0.8611170231579576im, -0.6963896877405945 + 0.8611170231579576im, -0.6963896877405945 + 0.8611170231579576im, -0.6963896877405945 + 0.8611170231579576im, -0.6963896877405945 + 0.8611170231579576im] ≈ ComplexF64[-0.4334488396252506 - 0.12206773565732487im, -0.4334488396252506 - 0.12206773565732487im, -0.4334488396252506 - 0.12206773565732487im, -0.4334488396252506 - 0.12206773565732487im, -0.4334488396252506 - 0.12206773565732487im, -0.4334488396252506 - 0.12206773565732487im, -0.4334488396252506 - 0.12206773565732487im, -0.4334488396252506 - 0.12206773565732487im, -0.4334488396252506 - 0.12206773565732487im, -0.4334488396252506 - 0.12206773565732487im]
       >
       > ERROR: LoadError: Test run finished with errors
       > in expression starting at /nix/store/rglc4g306vagny8pdn7581kdxpi409aw-julia-bin-1.10.7/share/julia/test/runtests.jl:95
       For full logs, run 'nix log /nix/store/4p2p3zckhzl05k32rr1pqih72br5qyji-julia-bin-1.10.7.drv'.
```
