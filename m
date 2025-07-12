From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sanitiseHeaderPathsHook: init
Date: Sat, 12 Jul 2025 21:46:57 +0000
Message-ID: <418819.c3066076010@nixpkgs.nixlore.dev>
In-Reply-To: <418819@nixpkgs.nixlore.dev>
References: <418819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418819#issuecomment-3066076010
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

steps to reproduce the issue:
```
nix-build -E 'with import ./. {}; ((ninja.override { buildDocs = false; }).overrideAttrs {separateDebugInfo = true; }).debug' && dwarfdump result-debug/lib/debug/ninja  | grep -o '/nix/store[^ "]*' | sort -u
```
prints /nix/store/eeeeee paths instead of real paths
