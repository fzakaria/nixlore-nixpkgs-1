From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-bin: Fix completion generation
Date: Sat, 03 Aug 2024 15:14:00 +0000
Message-ID: <331782.c2266782903@nixpkgs.nixlore.dev>
In-Reply-To: <331782@nixpkgs.nixlore.dev>
References: <331782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331782#issuecomment-2266782903
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YorikSar I could reproduce it :smiley:. Unfortunately, the installCheck phase fails with a go runtime error:
```console
Running phase: installCheckPhase
SIGSEGV: segmentation violation
PC=0xfffff7de1c4c m=5 sigcode=1 addr=0x60
signal arrived during cgo execution
goroutine 1 gp=0x40000021c0 m=5 mp=0x4000180008 [syscall]:
runtime.cgocall(0x11498, 0x40007a4ba8)
        /opt/hostedtoolcache/go/1.22.2/x64/src/runtime/cgocall.go:157 +0x44 fp=0x40007a4b70 sp=0x40007a4b30 pc=0x189d4
os/user._Cfunc_mygetpwuid_r(0x3e8, 0x40001a8c00, 0x400, 0x4000453d90, 0x4000453d94)
        _cgo_gotypes.go:163 +0x3c fp=0x40007a4ba0 sp=0x40007a4b70 pc=0x17d02c
os/user._C_getpwuid_r(0x3e8, 0x40001a8c00, 0x400)
...
```
[Full logs](https://logs.ofborg.org/?key=nixos/nixpkgs.331782&attempt_id=7c7ac705-2f09-4845-bea2-fbe9b34e5ef5)

However, I found a working solution. Instead of applying the autopatchelf twice, can you try the following and move the installShellCompletion part to the fixupPhase like this:
```nix
  fixupPhase = ''
    runHook preFixup
    runHook postFixup
    # the shell completion only works with a patched $out/bin/limactl and therefore
    # needs to run after the autopatchelf hook is executed in postFixup.
    installShellCompletion --cmd limactl \
      --bash <($out/bin/limactl completion bash) \
      --fish <($out/bin/limactl completion fish) \
      --zsh <($out/bin/limactl completion zsh)
  '';
```
This should then work without any go runtime error.
