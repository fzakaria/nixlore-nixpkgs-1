From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/26] pkgs/top-level/release-outpaths-parallel.nix 5x faster eval checks
Date: Thu, 23 Nov 2023 09:35:48 +0000
Message-ID: <269403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is implemented entirely in pure Nix code and a single call to `xargs`.

- It has already been used to [build the entire release packageset](https://github.com/NixOS/nixpkgs/pull/268097) at larger-than-Hydra scale.
  - This is a complete, working solution, not a component or a theoretical possibility.
- It works with any Nix interpreter, and is not cppnix-specific like Hydra is.
  - It does not need to link against any cppnix shared libraries.
  - It does not use cppnix's internal interfaces.
- It is in-tree as part of nixpkgs
  - It does not add additional out-of-repo dependencies with their own gatekeeping committees.



## Results

On a 32-core machine, the following command takes 4m58s:

```
NIX_BUILD_CORES=32 time pkgs/top-level/release-outpaths-parallel.sh false
```

and produces **exactly** the same output as this command (the one ofborg uses), which takes 24m10s:

```
time nix-env -qaP --no-name --out-path --arg checkMeta false -f pkgs/top-level/release-outpaths.nix | sort
```

... in 1/5th of the wall-clock time.  So the eval-check latency is reduced by 5x.  With `checkMeta=true` the ratio is almost identical: 37m54s with the current method, 7m38s with `release-outpaths-parallel`.

There is room to improve even further:

- Half of the 4m58s is spent in the (completely serial) `release-attrpaths-superset.nix` process.  However that process produces output incrementally, meaning that the parallel part of the eval-checks can be started as soon as the first line of `release-attrpaths-superset.nix` output is produced -- this should give another 25% improvement.
- Right now the `4*NUM_CORES` chunks are scheduled blindly, by simply taking alphabetical chunks of job attrpaths.  This results in a huge amount of duplicated work.  Simple dependency-based scheduling (possibly using the previous commit's attrpath dependency graph as an approximation of the current one) should give another large boost, possibly even 50%.

Includes

- https://github.com/NixOS/nixpkgs/pull/269356

---
GitHub: https://github.com/NixOS/nixpkgs/pull/269403
base-commit: 03f3b2b179f66bf71af69fadfc98ba207f4a7014
