From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_19: fix building libclc, add aliases
Date: Sun, 06 Oct 2024 18:26:41 +0000
Message-ID: <336465.c2395535474@nixpkgs.nixlore.dev>
In-Reply-To: <336465@nixpkgs.nixlore.dev>
References: <336465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336465#issuecomment-2395535474
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we update the `libclc` alias back to `llvmPackages_latest.libclc` or permanently point it to `llvmPackages.libclc`?

I tried to build Firefox on top of this branch. I had to update `wasilibc` to the current Git HEAD to pick up changes for LLVM 19 compatibility, but Firefox isn’t happy with the ABI change still:

```
firefox-unwrapped> wasm-ld: error: /nix/store/m4irdpziy5g59sqrl4mzclbicl28hnb4-wasilibc-static-wasm32-unknown-wasi-22-unstable-2024-09-26/lib/crt1-command.o: undefined symbol: __indirect_function_table
```

We will have to figure out what to do before switching the default to LLVM 19.
