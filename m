From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Sat, 17 May 2025 17:34:00 +0000
Message-ID: <400351.c2888506300@nixpkgs.nixlore.dev>
In-Reply-To: <400351@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2888506300
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saw this:

> Maybe we can introduce some kind of attribute-based-config system for CLI UX? I'm thinking of doing something like:
>
> ```
> nix-build -A <something>.useLLVM.withLLD.pkgs.hello
> nix-build -A <something>.useBolt.pkgs.hello
> ```
I like the principal this introduces but will complicate LLVM greatly when we have the toolchain attributes. Instead of just doing `pkgsLLVM`, we would have `useClang.useLLD.useLLVMbintools.useLLVMunwinder.useCompilerRT.useLibcxx.pkgs.hello` just to do `pkgsLLVM.hello`. We also have to maintain compatibility with previous versions of nixpkgs (see https://hintjens.gitbooks.io/social-architecture/content/chapter4.html) and would likely still have the problem of eval with aliases if we shoved it into aliases.
