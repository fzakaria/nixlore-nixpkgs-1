From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mupdf: 1.24.8 -> 1.24.9, fixes
Date: Thu, 19 Sep 2024 02:18:20 +0000
Message-ID: <342894.c2359844814@nixpkgs.nixlore.dev>
In-Reply-To: <342894@nixpkgs.nixlore.dev>
References: <342894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342894#issuecomment-2359844814
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What seems to be happening is that `mupdf` builds just fine standalone, but build `python311Packages.pymupdf` and it builds a fresh copy of `mupdf` and signals that missing package error.
> 
> Can you share how you are testing and details on your host system? (e.g. what exact command you are running to checkout the commit from this PR, what command to build, what macOS version, is sandbox enabled, etc)

1. Checked out `pr/emilazy/342894:push-truntykvnrrx` from within vscode and use `git pull` before each round of testing to get the latest updates
2. `nix-build -A python311Packages.pymudf` is what I'm running.
3. System info:
```sh
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
4. I get identical results with sandboxing on and off (`nix-build -A python311Packages.pymupdf --option sandbox false` vs. with the option set to `true`).
