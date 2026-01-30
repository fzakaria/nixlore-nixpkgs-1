From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Fri, 30 Jan 2026 03:01:18 +0000
Message-ID: <404864.c3821547830@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#issuecomment-3821547830
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I would say

- applying your patch
- including a specially crafted `vmlinux.h` that contains exactly what those two BPF programs need and nothing more

are pretty isomorphic options ;)

I always would definitely share https://github.com/torvalds/linux/commit/a887466562b425bd6183bf75b523c1477c9fd22d in the PR thread. IMO in-tree BPF using a subset is a coup de grace. Even the kernel devs think the kernel is too heavy a debt! Even for code which is (effectively, because in tree) versioned the same as the kernel!
