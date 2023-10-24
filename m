From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "stack smashing detected" since recent 23.05 upstream change when entering nix-shell with buildFHSUserEnv
Date: Tue, 24 Oct 2023 05:48:53 +0000
Message-ID: <262080.c1776573546@nixpkgs.nixlore.dev>
In-Reply-To: <262080@nixpkgs.nixlore.dev>
References: <262080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262080#issuecomment-1776573546
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After quite a bit of rebuilding the world, I confirmed that the `glibc: 2.37-8 -> 2.37-39` update https://github.com/NixOS/nixpkgs/commit/894988b6276a0185c0f36fdfd309bb1489d7813f is the commit which introduced this problem.

The crash when entering the `buildFHSUserEnv` shell, shown in my previous comments, comes from `dircolors` which is executed by `/etc/bashrc`. But many other programs die in the same way when they're executed in the FHS shell.

Issue #262775 points out that `LD_LIBRARY_PATH` is being set by `buildFHSUserEnv` and I found that if I `unset LD_LIBRARY_PATH` then the crashes go away. But I'm not sure how the glibc update from 2.37-8 to 2.37-39 is related.
