From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel update to 6.6.0 breaks CIFS/SMB mounting for DNS-based share addresses
Date: Mon, 06 Nov 2023 00:40:20 +0000
Message-ID: <265521.c1793908645@nixpkgs.nixlore.dev>
In-Reply-To: <265521@nixpkgs.nixlore.dev>
References: <265521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265521#issuecomment-1793908645
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The challenge is that it's the kernel calling into userspace so tracing syscalls probably won't help.

Here are some attempts from a different angle:
* `sudo bpftrace -v -e 'kretprobe:call_usermodehelper_setup { $i = (struct subprocess_info*) retval; print(str($i->path)); }'` ... indicates we're intending to attempt to do an upcall
* (some workqueue stuff happens afterwards so the callgraph is broken)
* `sudo bpftrace -v -e 'kprobe:kernel_execve { print(str(arg0)); join(arg1) }'` ... indicates we're actually really attempting do it. (There's only two users of the function it seems: upcalls and launching init.)

So the updated theory is that we're trying to do the upcall, and we can't find the binary resulting in `ENOENT` (the returncode part is likely but yet unproven). This is cached internally for `key_negative_timeout` (60s) giving us `ENOKEY` for that duration (likely but yet unproven). Then back to `ENOENT` and so on.
