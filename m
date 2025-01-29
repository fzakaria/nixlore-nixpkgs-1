From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpi: Silent crashing on for multi-node jobs since NixOS-24.11
Date: Wed, 29 Jan 2025 15:27:15 +0000
Message-ID: <377616.c2621967573@nixpkgs.nixlore.dev>
In-Reply-To: <377616@nixpkgs.nixlore.dev>
References: <377616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377616#issuecomment-2621967573
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `mpirun --prtemca plm_base_verbose 10 hostname` delivers the crucial clue:
```
[node2:1719636] [prterun-node2-1719636@0,0] plm:slurm: launching on nodes node3
[node2:1719636] [prterun-node2-1719636@0,0] plm:slurm: final top-level argv:
        srun --external-launcher --ntasks-per-node=1 --kill-on-bad-exit --mpi=none --cpu-bind=none --nodes=1 --nodelist=node3 --ntasks=1 prted --prtemca ess "slurm" --prtemca ess_base_nspace "prterun-node2-1719636@0" --prtemca ess_base_vpid "1" --prtemca ess_base_num_procs "2" --prtemca prte_hnp_uri "prterun-node2-1719636@0.0;tcp://192.168.2.2,192.168.3.2:60683:24,24" --prtemca PREFIXES "errmgr,ess,filem,grpcomm,iof,odls,oob,plm,prtebacktrace,prtedl,prteinstalldirs,prtereachable,ras,rmaps,rtc,schizo,state,hwloc,if,reachable" --prtemca plm_base_verbose "10" --prtemca pmix_session_server "1" --pmixmca psec "munge,native"
slurmstepd: error: execve(): prted: No such file or directory
srun: error: node3: task 0: Exited with exit code 2
```

The error tells us that openmpi can not find `prted`. The point is that openmpi-5 changed from the ORTE run time manager to PRRTE. 
We need to make sure that `prted` is in the path.

This works for me:
```
$ srun -N 2 --ntasks-per-node=2 --pty nix shell nixpkgs/nixos-24.11#mpi nixpkgs/nixos-24.11#prrte
$ mpirun hostname
```
(Not sure how to solve that in a user-friendly way? put `prrte` in `propagatedUserEnvPkgs` in openmi, etc. ?)
