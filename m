From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.rocprofiler: fix rocprof and rocprofv2
Date: Thu, 26 Oct 2023 23:47:21 +0000
Message-ID: <262798.c1782081493@nixpkgs.nixlore.dev>
In-Reply-To: <262798@nixpkgs.nixlore.dev>
References: <262798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262798#issuecomment-1782081493
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get this on a gfx10 / navi10 card (RX 5700 XT):
>
> ```
> ++ mktemp -d
> + cd /run/user/1000/tmp.p4asAXbx5a
> + curl -L https://gist.githubusercontent.com/pbsds/aab148188bdcf308f70053d3e53cefb4/raw/935bfe11709e9e3b69b89435bcd487c69a742e5b/test.hip
>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
>                                  Dload  Upload   Total   Spent    Left  Speed
> 100   977  100   977    0     0   3523      0 --:--:-- --:--:-- --:--:--  3527
> + hipcc test.hip
> + ./a.out
> DEVICE: AMD Radeon RX 5700 XT
> Max thread per block: 1024
> 0
> 1
> 2
> 3
> 4
> 5
> 6
> 7
> 8
> 9
> + rocprof --hip-trace ./a.out
> RPL: on '231026_163017' from '/nix/store/h7piknhdjnv4z4y880dlg2xbd3c9x665-rocprofiler-5.7.1' in '/run/user/1000/tmp.p4asAXbx5a'
> RPL: profiling '"./a.out"'
> RPL: input file ''
> RPL: output dir '/tmp/rpl_data_231026_163017_3895426'
> /nix/store/h7piknhdjnv4z4y880dlg2xbd3c9x665-rocprofiler-5.7.1/bin/rocprof: line 560: /bin/ls: No such file or directory
> Traceback (most recent call last):
>   File "/nix/store/h7piknhdjnv4z4y880dlg2xbd3c9x665-rocprofiler-5.7.1/libexec/rocprofiler/tblextr.py", line 797, in <module>
>     indir = re.sub(r'\/[^\/]*$', r'', infiles[0])
>                                       ~~~~~~~^^^
> IndexError: list index out of range
> Profiling data corrupted: ''
> + rocprofv2 ./a.out
> aqlprofile API table load failed: HSA_STATUS_ERROR: A generic error has occurred.
> /nix/store/h7piknhdjnv4z4y880dlg2xbd3c9x665-rocprofiler-5.7.1/bin/rocprofv2: line 246: 3895453 Aborted                 (core dumped) LD_PRELOAD=$LD_PRELOAD:$ROCM_DIR/lib/rocprofiler/librocprofiler_tool.so $*
> ++ pwd
> + rm -rf /run/user/1000/tmp.p4asAXbx5a
> ```
Noticed the /bin/ls error.
I don't think you're using this PR's patch, since that shouldn't be coming up.
https://github.com/NixOS/nixpkgs/blob/977784c08e7afed994d349e2bfd243f06b5a0d94/pkgs/development/rocm-modules/5/rocprofiler/0001-fix-shell-scripts.patch#L107C16-L107C16
