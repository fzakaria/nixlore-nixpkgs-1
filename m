From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdragon-docker: init at 12.0.4
Date: Sun, 02 Mar 2025 06:01:24 +0000
Message-ID: <386309.c2692575408@nixpkgs.nixlore.dev>
In-Reply-To: <386309@nixpkgs.nixlore.dev>
References: <386309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386309#issuecomment-2692575408
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed the generated `hello.elf` executable is statically linked but is not running on nixos.

```shell
$ nix run github:nixos/nixpkgs/refs/pull/386309/merge#libdragon-docker -- make
$ cd build
$ file hello.elf
hello.elf: ELF 32-bit MSB executable, MIPS, MIPS-III version 1 (SYSV), statically linked, with debug_info, not stripped
$ ./hello.elf
bash: ./hello.elf: cannot execute binary file: Exec format error
```

But as far as this tool (libdragon-docker) is concerned it seems to be working as expected.
