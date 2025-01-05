From: "bellackn" <bellackn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: protonmail-bridge-gui
Date: Sun, 05 Jan 2025 16:21:43 +0000
Message-ID: <371174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371174
X-GitHub-Login: bellackn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `protonmail-bridge-gui`

## Build log

Build Log
```
error: builder for '/nix/store/r7wahqqw1fkw6p00z8khqw7zq1pd9k29-breakpad-2023.06.01.drv' failed with exit code 2;
       last 25 log lines:
       > g++ -DHAVE_CONFIG_H -I. -I./src  -I./src   -Wmissing-braces -Wnon-virtual-dtor -Woverloaded-virtual -Wreorder -Wsign-compare -Wunused-local-typedefs -Wunused-variable -Wvla -Werror -fPIC -g -O2 -c -o src/common/linux/elfutils.o src/common/linux/elfutils.cc
       > g++ -DHAVE_CONFIG_H -I. -I./src  -I./src   -Wmissing-braces -Wnon-virtual-dtor -Woverloaded-virtual -Wreorder -Wsign-compare -Wunused-local-typedefs -Wunused-variable -Wvla -Werror -fPIC -g -O2 -c -o src/common/linux/file_id.o src/common/linux/file_id.cc
       > g++ -DHAVE_CONFIG_H -I. -I./src  -I./src   -Wmissing-braces -Wnon-virtual-dtor -Woverloaded-virtual -Wreorder -Wsign-compare -Wunused-local-typedefs -Wunused-variable -Wvla -Werror -fPIC -g -O2 -c -o src/common/linux/guid_creator.o src/common/linux/guid_creator.cc
       > g++ -DHAVE_CONFIG_H -I. -I./src  -I./src   -Wmissing-braces -Wnon-virtual-dtor -Woverloaded-virtual -Wreorder -Wsign-compare -Wunused-local-typedefs -Wunused-variable -Wvla -Werror -fPIC -g -O2 -c -o src/common/linux/linux_libc_support.o src/common/linux/linux_libc_support.cc
       > g++ -DHAVE_CONFIG_H -I. -I./src  -I./src   -Wmissing-braces -Wnon-virtual-dtor -Woverloaded-virtual -Wreorder -Wsign-compare -Wunused-local-typedefs -Wunused-variable -Wvla -Werror -fPIC -g -O2 -c -o src/common/linux/memory_mapped_file.o src/common/linux/memory_mapped_file.cc
       > g++ -DHAVE_CONFIG_H -I. -I./src  -I./src   -Wmissing-braces -Wnon-virtual-dtor -Woverloaded-virtual -Wreorder -Wsign-compare -Wunused-local-typedefs -Wunused-variable -Wvla -Werror -fPIC -g -O2 -c -o src/common/linux/safe_readlink.o src/common/linux/safe_readlink.cc
       > rm -f src/client/linux/libbreakpad_client.a
       > ar cru src/client/linux/libbreakpad_client.a src/client/linux/crash_generation/crash_generation_client.o src/client/linux/crash_generation/crash_generation_server.o src/client/linux/dump_writer_common/thread_info.o src/client/linux/dump_writer_common/ucontext_reader.o src/client/linux/handler/exception_handler.o src/client/linux/handler/minidump_descriptor.o src/client/linux/log/log.o src/client/linux/microdump_writer/microdump_writer.o src/client/linux/minidump_writer/linux_core_dumper.o src/client/linux/minidump_writer/linux_dumper.o src/client/linux/minidump_writer/linux_ptrace_dumper.o src/client/linux/minidump_writer/minidump_writer.o src/client/linux/minidump_writer/pe_file.o src/client/minidump_file_writer.o src/common/convert_UTF.o src/common/md5.o src/common/string_conversion.o src/common/linux/elf_core_dump.o src/common/linux/elfutils.o src/common/linux/file_id.o src/common/linux/guid_creator.o src/common/linux/linux_libc_support.o src/common/linux/memory_mapped_file.o src/common/linux/safe_readlink.o
       > ar: `u' modifier ignored since `D' is the default (see `U')
       > ranlib src/client/linux/libbreakpad_client.a
       > g++  -Wmissing-braces -Wnon-virtual-dtor -Woverloaded-virtual -Wreorder -Wsign-compare -Wunused-local-typedefs -Wunused-variable -Wvla -Werror -fPIC -g -O2   -o src/tools/linux/core2md/core2md src/tools/linux/core2md/core2md.o src/client/linux/libbreakpad_client.a src/common/path_helper.o
       > g++ -DHAVE_CONFIG_H -I. -I./src  -I./src   -Wmissing-braces -Wnon-virtual-dtor -Woverloaded-virtual -Wreorder -Wsign-compare -Wunused-local-typedefs -Wunused-variable -Wvla -Werror -fPIC -g -O2 -c -o src/tools/linux/pid2md/pid2md.o src/tools/linux/pid2md/pid2md.cc
       > g++  -Wmissing-braces -Wnon-virtual-dtor -Woverloaded-virtual -Wreorder -Wsign-compare -Wunused-local-typedefs -Wunused-variable -Wvla -Werror -fPIC -g -O2   -o src/tools/linux/pid2md/pid2md src/tools/linux/pid2md/pid2md.o src/client/linux/libbreakpad_client.a src/common/path_helper.o
       > g++ -DHAVE_CONFIG_H -I. -I./src  -I./src   -g -O2 -c -o src/common/tools_linux_dump_syms_dump_syms-dwarf_cfi_to_module.o `test -f 'src/common/dwarf_cfi_to_module.cc' || echo './'`src/common/dwarf_cfi_to_module.cc
       > g++ -DHAVE_CONFIG_H -I. -I./src  -I./src   -g -O2 -c -o src/common/tools_linux_dump_syms_dump_syms-dwarf_cu_to_module.o `test -f 'src/common/dwarf_cu_to_module.cc' || echo './'`src/common/dwarf_cu_to_module.cc
       > g++ -DHAVE_CONFIG_H -I. -I./src  -I./src   -g -O2 -c -o src/common/tools_linux_dump_syms_dump_syms-dwarf_line_to_module.o `test -f 'src/common/dwarf_line_to_module.cc' || echo './'`src/common/dwarf_line_to_module.cc
       > g++ -DHAVE_CONFIG_H -I. -I./src  -I./src   -g -O2 -c -o src/common/tools_linux_dump_syms_dump_syms-dwarf_range_list_handler.o `test -f 'src/common/dwarf_range_list_handler.cc' || echo './'`src/common/dwarf_range_list_handler.cc
       > g++ -DHAVE_CONFIG_H -I. -I./src  -I./src   -g -O2 -c -o src/common/tools_linux_dump_syms_dump_syms-language.o `test -f 'src/common/language.cc' || echo './'`src/common/language.cc
       > g++ -DHAVE_CONFIG_H -I. -I./src  -I./src   -g -O2 -c -o src/common/tools_linux_dump_syms_dump_syms-module.o `test -f 'src/common/module.cc' || echo './'`src/common/module.cc
       > src/common/module.cc: In member function 'bool google_breakpad::Module::AddFunction(Function*)':
       > src/common/module.cc:194:52: error: 'find_if' is not a member of 'std'; did you mean 'find'?
       >   194 |     FunctionSet::iterator existing_function = std::find_if(
       >       |                                                    ^~~~~~~
       >       |                                                    find
       > make: *** [Makefile:7971: src/common/tools_linux_dump_syms_dump_syms-module.o] Error 1
       For full logs, run 'nix log /nix/store/r7wahqqw1fkw6p00z8khqw7zq1pd9k29-breakpad-2023.06.01.drv'.
error: 1 dependencies of derivation '/nix/store/l5v8f096sif6d3x2dvbwcqjaipfh5fvr-sentry-native-0.7.17.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ldgqg01ybqy4lawqlhdsqza895m1njhj-protonmail-bridge-gui-3.15.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xivy7b1p50qg1wfjrcdkas43yh8my781-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6c2hz0kvd1dkwjj636k553m1azllclp1-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/syk6jy7mx30k8kb7grbn3v996365z55v-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sb8f4z9zwz91mph6kyic1dsc3prnp9iw-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xmszg57nwiq1aawqfx2n58qk9d9yawp0-nixos-system-barahir-25.05.20250102.6df2492.drv' failed to build
```
## Additional context

Full build log (too long to paste here): https://pastebin.com/rJUCf4n2

## Metadata
```
- system: `"x86_64-linux"`
- host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05.20250102.6df2492`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.24.11`
- channels(root): `"nixos-24.05"`
- nixpkgs: `/nix/store/apfqvr9kddcl6fscjvb92p4xdrqzcwk0-source`
```
## Notify maintainers

@daniel-fahey

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371174
