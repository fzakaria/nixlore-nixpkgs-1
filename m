From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocprofiler: fix rocprof and rocprofv2
Date: Fri, 27 Oct 2023 10:41:12 +0000
Message-ID: <262798.c1782693836@nixpkgs.nixlore.dev>
In-Reply-To: <262798@nixpkgs.nixlore.dev>
References: <262798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262798#issuecomment-1782693836
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think you're using this PR's patch, since that shouldn't be coming up.

Yeah, I merged this branch into some other branch, I would have expected it to work. Anyway, I tried again without merging and it seems to work fine.

Output
```
++ mktemp -d
+ cd /tmp/tmp.ulzeX6HqGV
+ curl -L https://gist.githubusercontent.com/pbsds/aab148188bdcf308f70053d3e53cefb4/raw/935bfe11709e9e3b69b89435bcd487c69a742e5b/test.hip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   977  100   977    0     0   2612      0 --:--:-- --:--:-- --:--:--  2612
+ hipcc test.hip
+ ./a.out
DEVICE: AMD Radeon RX 5700 XT
Max thread per block: 1024
0
1
2
3
4
5
6
7
8
9
+ rocprof --hip-trace ./a.out
RPL: on '231027_123732' from '/nix/store/2sml94akzdgpm9vvdbpxf096d2gcnnhp-rocprofiler-5.7.1' in '/tmp/tmp.ulzeX6HqGV'
RPL: profiling '"./a.out"'
RPL: input file ''
RPL: output dir '/tmp/rpl_data_231027_123732_4079854'
RPL: result dir '/tmp/rpl_data_231027_123732_4079854/input_results_231027_123732'
ROCtracer (4079874):
    HIP-trace(*)
DEVICE: AMD Radeon RX 5700 XT
Max thread per block: 1024
0
1
2
3
4
5
6
7
8
9
hsa_copy_deps: 0
scan ops data 1:2                                                                                                    File '/tmp/tmp.ulzeX6HqGV/results.copy_stats.csv' is generating
dump json 0:1
File '/tmp/tmp.ulzeX6HqGV/results.json' is generating
File '/tmp/tmp.ulzeX6HqGV/results.hip_stats.csv' is generating
dump json 11:12
File '/tmp/tmp.ulzeX6HqGV/results.json' is generating
File '/tmp/tmp.ulzeX6HqGV/results.stats.csv' is generating
dump json 0:1
File '/tmp/tmp.ulzeX6HqGV/results.json' is generating
+ rocprofv2 ./a.out
DEVICE: AMD Radeon RX 5700 XT
Max thread per block: 1024
0
1
2
3
4
5
6
7
8
9
Dispatch_ID(1), GPU_ID(1), Queue_ID(1), Queue_Index(0), Process_ID(4079928), Thread_ID(4079928), Grid_Size(1024), Workgroup_Size(1024), LDS(0), Scratch_Size(0), Arch_VGPR(8), Accumulative_VGPR(0), SGPR(128), Wave_Size(32), Kernel_Name("gene"), Begin_Timestamp(1465566548148299), End_Timestamp(1465566548153059), Correlation_ID(0)
++ pwd
+ rm -rf /tmp/tmp.ulzeX6HqGV
```
