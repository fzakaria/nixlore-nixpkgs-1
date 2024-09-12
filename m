From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: limine
Date: Thu, 12 Sep 2024 08:29:46 +0000
Message-ID: <304746.c2345610925@nixpkgs.nixlore.dev>
In-Reply-To: <304746@nixpkgs.nixlore.dev>
References: <304746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304746#issuecomment-2345610925
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because LLVM doesn't support zerocallusedregs hardening on RISC-V, it was silently failing here:

So to summarize:

If we remove the hardening flag zerocallusedregs, the existing derivation works.

To verify, run;
```bash
nix-build -E 'let pkgs = import <nixpkgs-unstable> {}; in pkgs.limine.overrideAttrs({ hardeningDisable = ["zerocallusedregs"]; })'
```
I'm also happy with a configurable derivation, such as `enableAll ? false` etc. As long as it can easily be configured using `.override()`.

Is this your plan for #341087?

Thanks everyone for looking into this and working towards a solution!
