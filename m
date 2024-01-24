From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ollama: 0.1.17 -> 0.1.21
Date: Wed, 24 Jan 2024 14:45:22 +0000
Message-ID: <283496.c1908275472@nixpkgs.nixlore.dev>
In-Reply-To: <283496@nixpkgs.nixlore.dev>
References: <283496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283496#issuecomment-1908275472
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peperunas 
```nix
$ nix build --nix-path nixpkgs=/home/user/.cache/nixpkgs-review/pr-283496-4/nixpkgs nixpkgs-overlays=/tmp/tmpdmpn18g5 --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/user/.cache/nixpkgs-review/pr-283496-4/build.nix
error: builder for '/nix/store/2m27p3qlh39ya4isx54siaxhmkxmh38w-ollama-0.1.21-go-modules.drv' failed with exit code 1;
       last 10 log lines:
       > + NO_WHOLE_ARCHIVE=-Wl,--no-whole-archive
       > + GCC_ARCH=
       > + git_module_setup
       > + '[' -n '' ']'
       > + '[' -d ../llama.cpp/gguf ']'
       > + git submodule init
       > fatal: not a git repository (or any parent up to mount point /)
       > Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
       > llm/generate/generate_linux.go:3: running "bash": exit status 128
       > /nix/store/v5irq7wvkr7kih0hhnch5nnv2dcq8c4f-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/2m27p3qlh39ya4isx54siaxhmkxmh38w-ollama-0.1.21-go-modules.drv'.
error: 1 dependencies of derivation '/nix/store/agfkqcjrzg8l853rxww9z5f8yzp3nmgw-ollama-0.1.21.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7k36hbypqdgr5ja9p9429biadx3kf1r9-review-shell.drv' failed to build
```

```
$ nix log /nix/store/2m27p3qlh39ya4isx54siaxhmkxmh38w-ollama-0.1.21-go-modules.drv
...
go: downloading github.com/twitchyliquid64/golang-asm v0.15.1
...
+ '[' -d ../llama.cpp/gguf ']'
+ git submodule init
fatal: not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
llm/generate/generate_linux.go:3: running "bash": exit status 128
/nix/store/v5irq7wvkr7kih0hhnch5nnv2dcq8c4f-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
```

Ran: `nixpkgs-review pr 283496` inside NixOS/nixpkgs -> commit 0f3d95b15cd1b210ecb00848a934761739075ffd (HEAD -> master, origin/master, origin/HEAD)
