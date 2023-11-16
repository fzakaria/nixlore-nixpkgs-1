From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openai-triton-llvm: fix aarch64 and cross-compilation
Date: Thu, 16 Nov 2023 01:55:17 +0000
Message-ID: <267209.c1813641976@nixpkgs.nixlore.dev>
In-Reply-To: <267209@nixpkgs.nixlore.dev>
References: <267209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267209#issuecomment-1813641976
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff LGTM, just running the builds now

```bash
❯ nix build github:Madouura/nixpkgs/pr/triton-llvm#pkgsCross.aarch64-multiplatform.python3Packages.torchWithRocm
error:
       … while evaluating the attribute 'drvPath'
...

         at /nix/store/zkjx4b3klwrsc3gk4pn3pi3j1hvqaws0-source/lib/customisation.nix:247:7:

...

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘rocm-llvm-llvm-5.7.1’ in /nix/store/zkjx4b3klwrsc3gk4pn3pi3j1hvqaws0-source/pkgs/development/rocm-modules/5/llvm/base.nix:160 is marked as broken, refusing to evaluate.
```

Is this expected? (Ofborg skipping darwin for the same reason?)


@azuwis could you please test `nix build github:Madouura/nixpkgs/pr/triton-llvm#python3Packages.torch` on darwin?
