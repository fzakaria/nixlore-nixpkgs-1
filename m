From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mixRelease fails when cross compiling under QEMU
Date: Sat, 15 Mar 2025 17:45:30 +0000
Message-ID: <390192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390192
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I struggled with SEGFAULT'ing `mixRelease` cross compiles for a while before I discovered that there is a known issue when trying to build post-JIT erlang/BEAM packages under QEMU [link](https://www.erlang.org/doc/apps/erts/erl_cmd.html#+JPperf).  Adding `ERL_FLAGS="+JPperf true"` fixed my issue and was easy enough to do manually, but I was wondering if `mixRelease` should be extended to do this by default if it is running under emulation.  I can do a PR, but I'm not sure how to detect if a given derivation is being executed under QEMU emulation or not.  Is this possible?

If that isn't possible, enabling this flag on something more coarse-grained, like detecting simply that we're in a cross-compilation might still be a better end user experience (if even that can be detected).  I'm not sure what the disadvantage to enabling this flag is, I believe it only applies to the build so I think at worst it could make builds slightly slower.  

Appreciate any input on the best approach here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390192
