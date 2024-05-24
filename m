From: "elpdt852" <elpdt852@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Simplify tensorflow-build by aligning its protobuf with rest of nixpkgs
Date: Fri, 24 May 2024 21:01:31 +0000
Message-ID: <314385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314385
X-GitHub-Login: elpdt852
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Tensorflow's dependencies has complicated overrides due to various grpc / protobuf / nvcc issues. We no longer see these issues are the current versions on nixpkgs.

When using packages like [transformers](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/transformers/default.nix) that depends on both tensorflow & pytorch, we ran into a fatal glibc error because the version of protobuf was not aligned.
```
Fatal glibc error: pthread_mutex_lock.c:94 (___pthread_mutex_lock): assertion failed: mutex->__data.__owner == 0
Error: signal 6:
  0 | libc.so.6             | 
  1 | libc.so.6             | 
  2 | libc.so.6             | raise
  3 | libc.so.6             | abort
  4 | libc.so.6             | 
  5 | libc.so.6             | 
  6 | libc.so.6             | pthread_mutex_lock
  7 | libprotobuf.so.32     | google::protobuf::DescriptorPool::FindFileByName(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) const
  8 | libprotobuf.so.32     |
  9 | libc.so.6             |
 10 | libprotobuf.so.32     | google::protobuf::internal::AssignDescriptors(google::protobuf::internal::DescriptorTable const* (*)(), std::once_flag*, google::protobuf::Metadata c
onst&)
 11 | libprotobuf.so.24.4.0 | google::protobuf::TextFormat::Parser::Parse(google::protobuf::io::ZeroCopyInputStream*, google::protobuf::Message*)
 12 | libtensorflow_cc.so.2 | tensorflow::ParseTextProto(std::basic_string_view<char, std::char_traits<char> >, std::basic_string_view<char, std::char_traits<char> >, google::prot
obuf::Message*)
 13 | libtensorflow_cc.so.2 | tensorflow::LoadProtoFromBuffer(std::basic_string_view<char, std::char_traits<char> >, google::protobuf::Message*)
 14 | libtensorflow_cc.so.2 |
 ```
Applying the changes in this PR addressed the issue and simplified tensorflow.

## Things done

I modified the `com_google_absl_add_log.patch` because otherwise fails with this error:
```
.../libtensorflow_framework.so.2: undefined reference to symbol '_ZN4absl12lts_2023012512log_internal21CheckOpMessageBuilder7ForVar2Ev'  
.../libabsl_log_internal_check_op.so.2301.0.0: error adding symbols: DSO missing from command line 
```
Which demangles to:
```
absl::lts_20230125::log_internal::CheckOpMessageBuilder::ForVar2()
```
Which can be addressed by including the linker flag in the appropriate BUILD file in tensorflow:
```
"-labsl_log_internal_check_op",
```
The other change addresses the incompatibility with gcc13 / clang16.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/314385
base-commit: d920273f0cd68ed881637c5df1ede2aff374d851
