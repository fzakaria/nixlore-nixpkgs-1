From: "gi0baro" <gi0baro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.granian: don't force a custom allocator
Date: Thu, 05 Jun 2025 20:29:59 +0000
Message-ID: <414234.c2946100792@nixpkgs.nixlore.dev>
In-Reply-To: <414234@nixpkgs.nixlore.dev>
References: <414234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414234#issuecomment-2946100792
X-GitHub-Login: gi0baro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I understand the performance concerns here, but also, "it works on x86-manylinux", as you can see, is clearly not enough.

I can't ensure that on 3rd party builds. I was talking about the official wheels produced by the project.
Also, why you need to recompile the whole thing? Is it because the the following dyn links are not avail on nix?

```
((.venv) ) root@98f8095abb14:/# ldd .venv/lib/python3.12/site-packages/granian/_granian.cpython-312-x86_64-linux-gnu.so
        libgcc_s.so.1 => /lib/x86_64-linux-gnu/libgcc_s.so.1 (0x00007ffffed2e000)
        librt.so.1 => /lib/x86_64-linux-gnu/librt.so.1 (0x00007ffffed29000)
        libpthread.so.0 => /lib/x86_64-linux-gnu/libpthread.so.0 (0x00007ffffed24000)
        libm.so.6 => /lib/x86_64-linux-gnu/libm.so.6 (0x00007ffffec44000)
        libdl.so.2 => /lib/x86_64-linux-gnu/libdl.so.2 (0x00007ffffec3f000)
        libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007ffffea5e000)
        /lib64/ld-linux-x86-64.so.2 (0x00007ffffffcb000)
```
