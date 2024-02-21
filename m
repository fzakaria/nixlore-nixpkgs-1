From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOS: Add support for CDI
Date: Wed, 21 Feb 2024 21:20:37 +0000
Message-ID: <284507.c1957974736@nixpkgs.nixlore.dev>
In-Reply-To: <284507@nixpkgs.nixlore.dev>
References: <284507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284507#issuecomment-1957974736
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything seems to be fine, this is the only thing I cannot explain:

```
❯ podman run --rm --device=nvidia.com/gpu=all -it ubuntu:latest ldd /usr/bin/nvidia-smi
	linux-vdso.so.1 (0x00007fff0c181000)
	libpthread.so.0 => /lib/x86_64-linux-gnu/libpthread.so.0 (0x00007f94ec666000)
	libm.so.6 => /lib/x86_64-linux-gnu/libm.so.6 (0x00007f94ec57f000)
	libdl.so.2 => /lib/x86_64-linux-gnu/libdl.so.2 (0x00007f94ec578000)
	libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007f94ec34f000)
	librt.so.1 => /lib/x86_64-linux-gnu/librt.so.1 (0x00007f94ec34a000)
	/nix/store/cyrrf49i2hm1w7vn2j945ic3rrzgxbqs-glibc-2.38-44/lib/ld-linux-x86-64.so.2 => /lib64/ld-linux-x86-64.so.2 (0x00007f94ec671000)
```

What is exactly the meaning of `=>` on this instance, and why is `/lib64` there?:

```
/nix/store/cyrrf49i2hm1w7vn2j945ic3rrzgxbqs-glibc-2.38-44/lib/ld-linux-x86-64.so.2 => /lib64/ld-linux-x86-64.so.2 (0x00007f94ec671000)
```

Anyhow, I think we can move on, and fix any issues that might appear due to this change. As I have stated before, I take ownership of this logic and I'm happy to address those issues.
