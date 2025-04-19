From: "zapoutix" <zapoutix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: godot_4
Date: Sat, 19 Apr 2025 16:00:19 +0000
Message-ID: <399818.c2816763743@nixpkgs.nixlore.dev>
In-Reply-To: <399818@nixpkgs.nixlore.dev>
References: <399818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399818#issuecomment-2816763743
X-GitHub-Login: zapoutix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello since yestuday godot-mono does not build on unstable
```
setting interpreter of /nix/store/an8df5flly3i12gd5248vza8gbcd9dvx-godot4-mono-4.4.1-stable-debug/lib/debug/.build-id/12/62adfcb7ac828e6837b7fc72ccd354f2b04b87.debug
patchelf: patchelf.cc:795: void ElfFile<Elf_Ehdr, Elf_Phdr, Elf_Shdr, Elf_Addr, Elf_Off, Elf_Dyn, Elf_Sym, Elf_Verneed, Elf_Versym>::rewriteSectionsExecutable() [with Elf_Ehdr = Elf64_Ehdr; Elf_Phdr = Elf64_Phdr; Elf_Shdr = Elf64_Shdr; Elf_Addr = long unsigned int; Elf_Off = long unsigned int; Elf_Dyn = Elf64_Dyn; Elf_Sym = Elf64_Sym; Elf_Verneed = Elf64_Verneed; Elf_Versym = short unsigned int]: Assertion `startAddr % getPageSize() == startOffset % getPageSize()' failed.
Traceback (most recent call last):
  File "/nix/store/cfykbaxf30y66h3nzwq8d5pg4zd4s5hi-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 467, in <module>
    main()
  File "/nix/store/cfykbaxf30y66h3nzwq8d5pg4zd4s5hi-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 440, in main
    auto_patchelf(
  File "/nix/store/cfykbaxf30y66h3nzwq8d5pg4zd4s5hi-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 339, in auto_patchelf
    dependencies += auto_patchelf_file(path, runtime_deps, append_rpaths, keep_libc, extra_args)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/cfykbaxf30y66h3nzwq8d5pg4zd4s5hi-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 241, in auto_patchelf_file
    subprocess.run(
  File "/nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/lib/python3.12/subprocess.py", line 573, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['patchelf', '--set-interpreter', '/nix/store/vbrdc5wgzn0w1zdp10xd2favkjn5fk7y-glibc-2.40-66/lib/ld-linux-x86-64.so.2', '/nix/store/an8df5flly3i12gd5248vza8gbcd9dvx-godot4-mono-4.4.1-stable-debug/lib/debug/.build-id/12/62adfcb7ac828e6837b7fc72ccd354f2b04b87.debug']' died with <Signals.SIGABRT: 6>.
error: builder for '/nix/store/8fn913lfh1v22kl62r9qxq0c7acg76nb-godot4-mono-4.4.1-stable.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/ifsim57b9gs7nrm355dzndai9k2mhmn7-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/niw22zwibs4hhg4yl2pbyj7iaqnnqg61-nixos-system-xxxx-24.11.716947.26d499fc9f1d.drv' failed to build

```
