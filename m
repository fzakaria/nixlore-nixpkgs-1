From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocprofv2: aqlprofile API table load failed
Date: Sun, 22 Oct 2023 08:21:20 +0000
Message-ID: <262615.c1774029514@nixpkgs.nixlore.dev>
In-Reply-To: <262615@nixpkgs.nixlore.dev>
References: <262615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262615#issuecomment-1774029514
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I need to do some work with `rocprofiler`.
> 
>     1. I need to make a patch that strips `hsa-amd-aqlprofile-bin`.
> 
>     2. Apparently I need to fix `rocprofiler` itself.
> 
> 
> I wonder if it's because I'm stripping out the test directories? Also yes, it looks like you're right. You can fix that by appending `ROCM_DIR=/nix/store/rocprofiler` for now. Although it seems to need `hsa-amd-aqlprofile` in `ROCM_DIR` too, so I'm not entirely sure it'll work. Try setting `ROCM_DIR` to `rocmPackages.meta.rocm-developer-tools`. You may just be able to run it from that as well.

I don't think that removing hsa-amd-aqlprofile-bin is a good idea, because without it, it loses performance counters support. I think there should at least be a rocprof derivation with aqlprofile.
