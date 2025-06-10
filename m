From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gk-cli: 2.1.2 -> 3.0.9
Date: Tue, 10 Jun 2025 22:30:20 +0000
Message-ID: <415707.c2960724661@nixpkgs.nixlore.dev>
In-Reply-To: <415707@nixpkgs.nixlore.dev>
References: <415707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415707#issuecomment-2960724661
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to keep shell completion by adding this in the `installPhase`
```sh
    installShellCompletion --cmd gk \
      --bash <($out/bin/gk completion bash) \
      --fish <($out/bin/gk completion fish) \
      --zsh <($out/bin/gk completion zsh)
```
But when `$out/bin/gk` is executed in the Nix build, it fails with no error message

When i execute the built program, it works on my NixOS

I don't know why

I tried to run `strace /nix/store/1xm6551iixqk208ycgvka7rxmh4yx9lj-gk-cli-3.0.8/bin/gk`

There are differences between the Nix build and my normal environment

But i don't understand enough the `strace` output, so i asked an AI, it spotted that
```diff
-openat(AT_FDCWD, "/sys/kernel/mm/transparent_hugepage/hpage_pmd_size", O_RDONLY) = 3
+openat(AT_FDCWD, "/sys/kernel/mm/transparent_hugepage/hpage_pmd_size", O_RDONLY) = -1 ENOENT (No such file or directory)
```
This system call is done at the beginning of the execution of the program

---

I don't know how to includes shell completion, i think we could merge without it and look for a solution later
