From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocprofiler: fix rocprof and rocprofv2
Date: Thu, 26 Oct 2023 14:08:28 +0000
Message-ID: <262798.c1781207955@nixpkgs.nixlore.dev>
In-Reply-To: <262798@nixpkgs.nixlore.dev>
References: <262798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262798#issuecomment-1781207955
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been trying it out, rebuilding my system with rocm stuff enabled, and no luck... My repro for those interested:
```shell
NIXPKGS_ALLOW_UNFREE=1 ROC_ENABLE_PRE_VEGA=1 nix shell --impure github:Madouura/nixpkgs/pr/rocprofiler#rocmPackages.{clr,rocprofiler} -c bash -x <(cat <<'EOF'
    cd "$(mktemp -d)"

    curl -L https://gist.githubusercontent.com/pbsds/aab148188bdcf308f70053d3e53cefb4/raw/935bfe11709e9e3b69b89435bcd487c69a742e5b/test.hip > test.hip
    hipcc test.hip
    ./a.out
    rocprof --hip-trace ./a.out
    rocprofv2 ./a.out

    rm -rf "$(pwd)"
EOF
)
```
output:
```
+ hipcc test.hip
+ ./a.out
DEVICE: 
Max thread per block: 0
/dev/fd/63: line 5: 21052 Floating point exception(core dumped) ./a.out
+ rocprof --hip-trace ./a.out
RPL: on '231026_160503' from '/nix/store/2sml94akzdgpm9vvdbpxf096d2gcnnhp-rocprofiler-5.7.1' in '/tmp/tmp.bZ4F6eKy5e'
RPL: profiling '"./a.out"'
RPL: input file ''
RPL: output dir '/tmp/rpl_data_231026_160503_21061'
RPL: result dir '/tmp/rpl_data_231026_160503_21061/input_results_231026_160503'
ROCtracer (21083):
    HIP-trace(*)
/nix/store/2sml94akzdgpm9vvdbpxf096d2gcnnhp-rocprofiler-5.7.1/bin/rocprof: line 301: 21083 Floating point exception(core dumped) "./a.out"
+ rocprofv2 ./a.out
DEVICE: hg���
Max thread per block: 0
/nix/store/2sml94akzdgpm9vvdbpxf096d2gcnnhp-rocprofiler-5.7.1/bin/rocprofv2: line 247: 21138 Floating point exception(core dumped) LD_PRELOAD=$LD_PRELOAD:$ROCPROFILER_DIR/lib/rocprofiler/librocprofiler_tool.so $*
```
Could you post your result @flakebi ? I'm sorry if I'm being overly cautious.
