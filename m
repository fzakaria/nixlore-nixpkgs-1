From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Handling multiple versions of CUDA libraries in the same closure
Date: Sat, 14 Sep 2024 04:43:55 +0000
Message-ID: <341650.c2350832752@nixpkgs.nixlore.dev>
In-Reply-To: <341650@nixpkgs.nixlore.dev>
References: <341650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341650#issuecomment-2350832752
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I need to manually debug these kinds of issues, I use `LD_DEBUG=libs` but it's output isn't easy to parse. You might find using the `LD_AUDIT` [interface](https://linux.die.net/man/7/rtld-audit) easier and more informative. Unfortunately the only user space tool that implements it, `latrace`, appears to be unmaintained and not functional. Luckily the `LD_AUDIT` interface is only a few functions.

Is the thought that CUDA libraries are loading in a non-predictable fashion due to the use of `dlopen` or some source of non-determinism effecting the dynamic linker `/lib/ld-linux.so.2`?
