From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Tue, 27 Jan 2026 09:25:25 +0000
Message-ID: <404864.c3804072886@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#issuecomment-3804072886
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to give it a go again today and came up with this https://github.com/systemd/systemd/compare/main...dramforever:systemd:no-vmlinux-h

I haven't figured out how to properly create a rootfs yet, but with this mountfsd/nsresourced should be working. I was able to start a container while unprivileged. I had to use `--register=no` as in `systemd-nspawn --register=no -D something` because registering via machined also requires privileges, it seems, but with that it at least *starts*.

I'm cautiously confident that this will be accepted upstream. Given that upstream already has a `restrict-fs.bpf.c` that does similar things, this isn't really me trying to use a novel approach. There are a few more types to include though...

The same, rebased and adjusted on 258.3: https://github.com/systemd/systemd/compare/main...dramforever:systemd:no-vmlinux-h-258.3 This should work on 258.2 too. But I'll probably not keep this branch updated with minor changes.

- - -

Here's a problem I ran into that I've seemingly solved by doing nothing:

https://github.com/libbpf/libbpf/blob/45e89348ec74617c11cd5241ccd0ffc91dfd03c4/src/bpf_tracing.h#L85

Yes, `<bpf/bpf_tracing.h>` changes its behavior depending on whether `__VMLINUX_H__` is defined. That was certainly a headscratcher...
