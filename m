From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sage: 10.0 -> 10.2
Date: Sat, 27 Jan 2024 20:24:19 +0000
Message-ID: <283322.c1913326228@nixpkgs.nixlore.dev>
In-Reply-To: <283322@nixpkgs.nixlore.dev>
References: <283322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283322#issuecomment-1913326228
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have problem building sage from unstable:

```
$ nix build .#sage
error: builder for '/nix/store/dqs8zz45330l72r9y3kimnny070wj4gr-python3.11-primecountpy-0.1.0.drv' failed with exit code 1;
       last 10 log lines:
       > checking for references to /build/ in /nix/store/dhf01bl49dmqj6bwdaw82nz585xyh1fy-python3.11-primecountpy-0.1.0-dist...
       > patching script interpreter paths in /nix/store/dhf01bl49dmqj6bwdaw82nz585xyh1fy-python3.11-primecountpy-0.1.0-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: pythonCatchConflictsPhase
       > Found duplicated packages in closure for dependency 'cython':
       >  cython 0.29.36 (/nix/store/hn15nr4k2zk2akfyv0szcwg21zdnds6k-python3.11-cython-0.29.36/lib/python3.11/site-packages/Cython-0.29.36.dist-info)
       >   cython 3.0.6 (/nix/store/xx59gyk65a4s5vrmql8dyddx69dbvwfi-python3.11-cython-3.0.6/lib/python3.11/site-packages/Cython-3.0.6.dist-info)
       >
       > Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
       For full logs, run 'nix log /nix/store/dqs8zz45330l72r9y3kimnny070wj4gr-python3.11-primecountpy-0.1.0.drv'.
error: 1 dependencies of derivation '/nix/store/kd6ig9860k1lvls641zznvs0616k8sf5-python3-3.11.7-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rw9412qz125d7h1wfdsdzzl6vjkm3r8b-python3.11-sagelib-10.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hlcszwgsclllah0cjfmz6jkkvpy2vy43-sage-with-env-10.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l7arwkx6f3hq8i5llyzdisr4qj827335-sage-10.0.drv' failed to build
```
