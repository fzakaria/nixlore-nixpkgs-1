From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 00:04:04 +0000
Message-ID: <417811.c2989441463@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2989441463
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **`aarch64-linux` (sandbox = true)**
> ❌ 3 packages failed to build:
> * vectorcode
> * vectorcode.dist
> * vimPlugins.vectorcode-nvim


The error in the logs doesn't seem related the concurrency issue, which seems to have been fixed by `pytestFlags = [ "--numprocesses=1" ]`.

When introduced by @GaetanLepage in https://github.com/NixOS/nixpkgs/pull/394565, vectorcode was marked "broken" on aarch64-linux. This seems to have been inherited from chromadb.

It looks like https://github.com/NixOS/nixpkgs/pull/412528 (accidentally?) removed `meta.broken` from chromadb in [`e54888cf`](https://github.com/NixOS/nixpkgs/commit/e54888cf51f66852e94a0a29df2ae6edc0a625bb#diff-76aaaa9544d4848d5d01c649fbc0a2881b25f988ab7ac57525d0b379b92c2e30L180), so I'll add it back in a separate commit here. cc @sarahec

---

Should `--numprocesses=1` and/or `meta.broken = isLinux && isAarch64` be added to the base package or the overridden package?
