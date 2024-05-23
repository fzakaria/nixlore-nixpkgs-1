From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "systemd: enable debug info"
Date: Thu, 23 May 2024 08:16:56 +0000
Message-ID: <313897.c2126506581@nixpkgs.nixlore.dev>
In-Reply-To: <313897@nixpkgs.nixlore.dev>
References: <313897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313897#issuecomment-2126506581
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I initially did a local cherry-pick to master, but `bpftools` doesn't seem to be fixed there yet:

```
[466/1864] Generating src/core/bpf/restrict_fs/restrict-fs.bpf.unstripped.o with a custom command
clang: warning: argument unused during compilation: '--gcc-toolchain=/nix/store/mn98jbwm09026dzh8vf8hn7hvm2iiqs4-gcc-13.2.0' [-Wunused-comma
nd-line-argument]
[467/1864] Generating src/core/bpf/restrict_fs/restrict-fs.bpf.o with a custom command
FAILED: src/core/bpf/restrict_fs/restrict-fs.bpf.o 
/nix/store/lvj61gdnla51sr84fjxvf2rnzya2400a-bpftools-6.7/bin/bpftool gen object src/core/bpf/restrict_fs/restrict-fs.bpf.o src/core/bpf/rest
rict_fs/restrict-fs.bpf.unstripped.o
Error: failed to link 'src/core/bpf/restrict_fs/restrict-fs.bpf.unstripped.o': Invalid argument (22)
```

A quick search on what to cherry-pick on the staging branch didn't find anything obvious (like a `bpftools` bump). Is there a commit you can point me at that I can cherry-pick to test this without rebuilding the world?
