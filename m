From: "sysedwinistrator" <sysedwinistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovide-0.13.0
Date: Wed, 29 May 2024 10:22:04 +0000
Message-ID: <314827.c2137069863@nixpkgs.nixlore.dev>
In-Reply-To: <314827@nixpkgs.nixlore.dev>
References: <314827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314827#issuecomment-2137069863
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed by https://github.com/neovide/neovide/pull/2587, which is included 0.13.1.
There's already an open PR: https://github.com/NixOS/nixpkgs/pull/315210

The issue is that on macOS, one test is running a login shell via /usr/bin/login, which resets the environment including the PATH. Because of that, the test could no longer find the nvim binary. The fix is to not use a login shell when `TERM` is set (Nix hardcodes `TERM` to `xterm-256color` since 2.3: https://github.com/NixOS/nix/blob/5786e1ae7c300b3c7434e7df99b41f180dc42e37/doc/manual/src/release-notes/rl-2.3.md?plain=1#L28-L31)
