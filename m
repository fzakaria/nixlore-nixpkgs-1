From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Sun, 31 Aug 2025 16:33:37 +0000
Message-ID: <404864.c3240260568@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#issuecomment-3240260568
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Not clear how to provide a universal `vmlinux.h` that works well across runtime kernel configurations.
2. `libbpf/vmlinux.h` explicitly disclaims that it is for development only and has no stability guarantees.
3. The BPF code here only needs a UAPI header or two and a small handful of stub `struct` definitions with one or two fields each.
4. Also you need to do manual declarations to support e.g. multiple kernel versions after they change around fields anyway.
5. So it seems like the “prod‐ready” thing is to not rely on `vmlinux.h` and manually declare the stuff you need that isn’t stable UAPI.
6. We should make a minimal patch to inline the necessary declarations into the code and try to upstream it with an expanded version of the above rationale. This would also reduce some build system complexity they have. If they say yes, the problem is solved.
7. If they say no, back to square one. In that case probably the most elegant thing is to generate our own `vmlinux.h` files in `linux.dev` and just cross our fingers that it will work when used on a different kernel. This is the equivalent of what Arch does.

I will try to look at finishing the patch and sending a PR upstream today. @dramforever got it down to https://gist.github.com/dramforever/2e7c3f0a485ba8a45facaec991d81eb1 but I think much of the stuff in there should be unnecessary with the right UAPI includes.
