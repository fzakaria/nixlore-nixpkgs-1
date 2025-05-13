From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Or-tools: wrong path in the configuration file
Date: Tue, 13 May 2025 08:53:39 +0000
Message-ID: <342520.c2875605890@nixpkgs.nixlore.dev>
In-Reply-To: <342520@nixpkgs.nixlore.dev>
References: <342520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342520#issuecomment-2875605890
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this is solved:
```
$ export MZN_SOLVER_PATH=$(readlink -f $(dirname $(which fzn-cp-sat))/../share/minizinc/solvers):$MZN_SOLVER_PATH
$ minizinc --solvers
MiniZinc driver.
Available solver configurations:
  COIN-BC 2.10.4/1.17.4 (org.minizinc.mip.coin-bc, mip, float, api, osicbc, coinbc, cbc)
  CPLEX <unknown version> (org.minizinc.mip.cplex, mip, float, api)
  Gecode 6.2.0 (org.gecode.gecode, default solver, cp, int, float, set, restart)
  Gurobi <unknown version> (org.minizinc.mip.gurobi, mip, float, api)
  HiGHS <unknown version> (org.minizinc.mip.highs, mip, float, api, highs)
  OR Tools CP-SAT 9.12.9999 (cp-sat, cp-sat, cp, lcg, int)
  SCIP <unknown version> (org.minizinc.mip.scip, mip, float, api)
  Xpress <unknown version> (org.minizinc.mip.xpress, mip, float, api)
Search path for solver configurations:
  /nix/store/6gbwydzy05lrdi3pwz7c9rlbplny16zm-or-tools-9.12/share/minizinc/solvers
  /nix/store/jb9fnrp8fxm4m808asghnkk6ybrfd83s-minizinc-2.9.2/share/minizinc/solvers

```
