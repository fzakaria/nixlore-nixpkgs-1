From: "leonvonrabenmond" <leonvonrabenmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: julia-bin
Date: Mon, 28 Oct 2024 14:15:51 +0000
Message-ID: <351898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351898
X-GitHub-Login: leonvonrabenmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Hydra failed to build *julia-bin*

### Build log
```
misc                                             (48) |         failed at 2024-10-17T17:19:27.600
Test Failed at /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/test/misc.jl:403
  Expression: after_comp - before_comp < 6000000000
   Evaluated: 0x000000018958b057 < 6000000000


MbedTLS_jll                                      (47) |    17.25 |   0.00 |  0.0 |       2.41 |   381.65
Mmap                                             (47) |        started at 2024-10-17T17:19:33.449
┌ Warning: Failed to gracefully kill worker 48, sending SIGTERM
└ @ Distributed /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/managers.jl:750
MPFR_jll                                         (19) |    89.93 |   0.00 |  0.0 |       1.92 |   490.03
MozillaCACerts_jll                               (19) |        started at 2024-10-17T17:20:09.228
MozillaCACerts_jll                               (19) |     3.45 |   0.00 |  0.0 |       0.46 |   490.03
NetworkOptions                                   (19) |        started at 2024-10-17T17:20:13.739
Libdl                                            (28) |   154.65 |   0.00 |  0.0 |     102.89 |   784.44
OpenBLAS_jll                                     (28) |        started at 2024-10-17T17:20:47.238
OpenBLAS_jll                                     (28) |     0.43 |   0.00 |  0.0 |       0.29 |   784.44
OpenLibm_jll                                     (28) |        started at 2024-10-17T17:20:47.695
ERROR: LoadError: TaskFailedException
Stacktrace:
  [1] try_yieldto(undo::typeof(Base.ensure_rescheduled))
    @ Base ./task.jl:958
  [2] wait()
    @ Base ./task.jl:1022
  [3] wait(c::Base.GenericCondition{ReentrantLock}; first::Bool)
    @ Base ./condition.jl:130
  [4] wait
    @ ./condition.jl:125 [inlined]
  [5] take_buffered(c::Channel{Any})
    @ Base ./channels.jl:493
  [6] take!
    @ ./channels.jl:487 [inlined]
  [7] sync_end(c::Channel{Any})
    @ Base.Experimental ./experimental.jl:61
  [8] macro expansion
    @ ./experimental.jl:104 [inlined]
  [9] macro expansion
    @ ./timing.jl:421 [inlined]
 [10] (::var"#31#39")()
    @ Main /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/test/runtests.jl:254
 [11] cd(f::var"#31#39", dir::String)
    @ Base.Filesystem ./file.jl:112
 [12] top-level scope
    @ /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/test/runtests.jl:100

    nested task error: TaskFailedException
    
        nested task error: Timed out waiting to read host:port string from worker.
        Stacktrace:
         [1] worker_from_id(pg::Distributed.ProcessGroup, i::Int64)
           @ Distributed /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/cluster.jl:1093
         [2] worker_from_id
           @ /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/cluster.jl:1090 [inlined]
         [3] remote_do
           @ /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/remotecall.jl:557 [inlined]
         [4] kill(manager::Distributed.LocalManager, pid::Int64, config::WorkerConfig; exit_timeout::Int64, term_timeout::Int64)
           @ Distributed /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/managers.jl:743
         [5] kill
           @ /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/managers.jl:741 [inlined]
         [6] create_worker(manager::Distributed.LocalManager, wconfig::WorkerConfig)
           @ Distributed /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/cluster.jl:604
         [7] setup_launched_worker(manager::Distributed.LocalManager, wconfig::WorkerConfig, launched_q::Vector{Int64})
           @ Distributed /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/cluster.jl:545
         [8] (::Distributed.var"#45#48"{Distributed.LocalManager, Vector{Int64}, WorkerConfig})()
           @ Distributed /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/cluster.jl:501
        
        caused by: Timed out waiting to read host:port string from worker.
        Stacktrace:
         [1] read_worker_host_port(io::Base.PipeEndpoint)
           @ Distributed /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/cluster.jl:344
         [2] connect(manager::Distributed.LocalManager, pid::Int64, config::WorkerConfig)
           @ Distributed /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/managers.jl:580
         [3] create_worker(manager::Distributed.LocalManager, wconfig::WorkerConfig)
           @ Distributed /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/cluster.jl:600
         [4] setup_launched_worker(manager::Distributed.LocalManager, wconfig::WorkerConfig, launched_q::Vector{Int64})
           @ Distributed /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/cluster.jl:545
         [5] (::Distributed.var"#45#48"{Distributed.LocalManager, Vector{Int64}, WorkerConfig})()
           @ Distributed /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/cluster.jl:501
    Stacktrace:
      [1] sync_end(c::Channel{Any})
        @ Base ./task.jl:466
      [2] macro expansion
        @ ./task.jl:499 [inlined]
      [3] addprocs_locked(manager::Distributed.LocalManager; kwargs::@Kwargs{exename::Cmd, exeflags::Cmd})
        @ Distributed /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/cluster.jl:490
      [4] addprocs_locked
        @ /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/cluster.jl:456 [inlined]
      [5] addprocs(manager::Distributed.LocalManager; kwargs::@Kwargs{exename::Cmd, exeflags::Cmd})
        @ Distributed /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/cluster.jl:450
      [6] addprocs
        @ /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/cluster.jl:443 [inlined]
      [7] #addprocs#262
        @ /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/managers.jl:470 [inlined]
      [8] addprocs_with_testenv(X::Int64; rr_allowed::Bool, kwargs::@Kwargs{})
        @ Main /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/test/testenv.jl:46
      [9] addprocs_with_testenv
        @ /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/test/testenv.jl:40 [inlined]
     [10] (::var"#37#47"{Vector{Task}, var"#print_testworker_errored#43"{ReentrantLock, Int64, Int64}, var"#print_testworker_stats#41"{ReentrantLock, Int64, Int64, Int64, Int64, Int64, Int64}, Vector{Any}, Dict{String, DateTime}})()
        @ Main /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/test/runtests.jl:281
in expression starting at /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/test/runtests.jl:100
OpenLibm_jll                                     (28) |    82.32 |   0.00 |  0.0 |       6.21 |   784.44
Dates/arithmetic                                 (20) |  1104.97 | 315.26 | 28.5 |     624.85 |   381.65
Printf                                           (20) |        started at 2024-10-17T17:22:40.082
PCRE2_jll                                        (28) |        started at 2024-10-17T17:22:40.768
┌ Warning: Forcibly interrupting busy workers
│   exception = rmprocs: pids [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 49] not terminated after 5.0 seconds.
└ @ Distributed /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/cluster.jl:1253
┌ Warning: rmprocs: process 1 not removed
└ @ Distributed /nix/store/rw8rdgywaz9g8dxbdgyjvfnycs4aflvr-julia-bin-1.11.1/share/julia/stdlib/v1.11/Distributed/src/cluster.jl:1049
```
Full log: https://hydra.nixos.org/build/275631876/nixlog/1

### Additional context

https://hydra.nixos.org/build/275631876

### Notify maintainers

@7c6f434c
@NickCao
@wegank

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351898
