From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: recoll: illegal instruction on Intel i3
Date: Fri, 06 Jun 2025 11:44:01 +0000
Message-ID: <414499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414499
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

recollindex dies with `Illegal instruction` when run on a machine with Intel i3 Processor.

### Steps to reproduce

run `recollindex` on nixos-25.05 on a machine with intel i3 processor.

### Expected behaviour

expecting recollindex to not crash

### Screenshots

_No response_

### Relevant log output

```console
Stack trace:

                #0  0x00007f8cf42b7f46 _ZNK7simdutf8internal29available_implementation_list21detect_best_supportedEv (librecoll.so.39 + 0x2b7f46)
                #1  0x00007f8cf42b845d _ZNK7simdutf8internal49detect_best_supported_implementation_on_first_use8set_bestEv (librecoll.so.39 + 0x2b845d)
                #2  0x00007f8cf42baf41 _ZNK7simdutf8internal49detect_best_supported_implementation_on_first_use13validate_utf8EPKcm (librecoll.so.39 + 0x2baf41)
                #3  0x00007f8cf4349e83 _Z9transcodeRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERS4_S6_S6_Pi (librecoll.so.39 + 0x349e83)
                #4  0x00007f8cf412b014 _Z14compute_utf8fnPK9RclConfigRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEb (librecoll.so.39 + 0x12b014)
                #5  0x00000000004227df _ZN9FsIndexer14processonefileEP9RclConfigRKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERKN10MedocUtils8PathStatERKSt3mapIS7_S7_St4lessIS7_ESaISt4pairIS8_S7_EEE (/nix/store/w7rlm948jvaxfqs942v7kdks8xna44j1-recoll-1.39.1/bin/.recollindex-wrapped + 0x227df)
                #6  0x00000000004255ef _Z25FsIndexerInternfileWorkerPv (/nix/store/w7rlm948jvaxfqs942v7kdks8xna44j1-recoll-1.39.1/bin/.recollindex-wrapped + 0x255ef)
                #7  0x00007f8cf3ced064 execute_native_thread_routine (libstdc++.so.6 + 0xed064)
                #8  0x00007f8cf3897e63 start_thread (libc.so.6 + 0x97e63)
                #9  0x00007f8cf391bdbc __clone3 (libc.so.6 + 0x11bdbc)
```

### Additional context

It worked with nixos-24.11 everywhere and it works with nixos-25.05 on a machine with i5 processor. Not yet tested how it behaves on Core2Duo and AMD.
Maybe an upstream bug in `detect_best_supportedEv ` in `librecoll.so`? I have not found a related bugreport in https://framagit.org/medoc92/recoll/-/issues yet

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.05 (Warbler), 25.05.20250605.4792576`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/0sg4h9ihh33mpg0lsc8idsir4zb9p2xj-source`


### Notify maintainers

@jcumming @ehmry
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/414499
