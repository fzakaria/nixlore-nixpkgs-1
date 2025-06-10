From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 10 Jun 2025 17:11:40 +0000
Message-ID: <406740.c2960032296@nixpkgs.nixlore.dev>
In-Reply-To: <406740@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#issuecomment-2960032296
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disclaimer: this was done on macOS Tahoe so it may just be the developer beta breaking things. I'll try to reproduce on a different system later.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 406740`
Commit: `72ed55c84f7e4bf0650aca115f8e356b18f3af53`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- cudaPackages.cudnn_samples

  :white_check_mark: 3 packages built:

- cudaPackages._rawManifests (cudaPackages_11._rawManifests)
- nix-init
- nixpkgs-manual

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- cudaPackages.cudnn_samples
- cudaPackages_11.cudnn_samples

  :white_check_mark: 3 packages built:

- cudaPackages._rawManifests (cudaPackages_11._rawManifests)
- nix-init
- nixpkgs-manual

---

Error logs: `x86_64-darwin`

cudaPackages.cudnn_samples
<pre>patching script interpreter paths in /nix/store/2h70g6pqn2gzqk655a30fw6mmks4b2iz-cudnn_samples-9.9.0.52
Traceback (most recent call last):
  File "/nix/store/ixghkspij948a21p5pj8q6hqa1nv3fpb-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 462, in <module>
    with open_elf(interpreter_path) as interpreter:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/g13l84j8gn1fdhl3pzkg2r9ip9jz1hhd-python3-3.12.10/lib/python3.12/contextlib.py", line 137, in __enter__
    return next(self.gen)
           ^^^^^^^^^^^^^^
  File "/nix/store/ixghkspij948a21p5pj8q6hqa1nv3fpb-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 30, in open_elf
    yield ELFFile(stream)
          ^^^^^^^^^^^^^^^
  File "/nix/store/d9n6vh1fc5any900sxcffnqyd22snwy1-python3-3.12.10-env/lib/python3.12/site-packages/elftools/elf/elffile.py", line 73, in __init__
    self._identify_file()
  File "/nix/store/d9n6vh1fc5any900sxcffnqyd22snwy1-python3-3.12.10-env/lib/python3.12/site-packages/elftools/elf/elffile.py", line 631, in _identify_file
    elf_assert(magic == b'\x7fELF', 'Magic number does not match')
  File "/nix/store/d9n6vh1fc5any900sxcffnqyd22snwy1-python3-3.12.10-env/lib/python3.12/site-packages/elftools/common/utils.py", line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
  File "/nix/store/d9n6vh1fc5any900sxcffnqyd22snwy1-python3-3.12.10-env/lib/python3.12/site-packages/elftools/common/utils.py", line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>

---

Error logs: `aarch64-darwin`

cudaPackages.cudnn_samples
<pre>patching script interpreter paths in /nix/store/lcqdzqbzak5ynlnbi0jcxzq73zak5ad0-cudnn_samples-9.9.0.52
Traceback (most recent call last):
  File "/nix/store/c9xjq9g2hk1zdfq296graj6ifvnx8064-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 462, in <module>
    with open_elf(interpreter_path) as interpreter:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v0vy1c59f0vf71h64caw17hzymvg0zms-python3-3.12.10/lib/python3.12/contextlib.py", line 137, in __enter__
    return next(self.gen)
           ^^^^^^^^^^^^^^
  File "/nix/store/c9xjq9g2hk1zdfq296graj6ifvnx8064-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 30, in open_elf
    yield ELFFile(stream)
          ^^^^^^^^^^^^^^^
  File "/nix/store/zkrbj0xva1zaz9qphxkc8ja3b2yb3k7i-python3-3.12.10-env/lib/python3.12/site-packages/elftools/elf/elffile.py", line 73, in __init__
    self._identify_file()
  File "/nix/store/zkrbj0xva1zaz9qphxkc8ja3b2yb3k7i-python3-3.12.10-env/lib/python3.12/site-packages/elftools/elf/elffile.py", line 631, in _identify_file
    elf_assert(magic == b'\x7fELF', 'Magic number does not match')
  File "/nix/store/zkrbj0xva1zaz9qphxkc8ja3b2yb3k7i-python3-3.12.10-env/lib/python3.12/site-packages/elftools/common/utils.py", line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
  File "/nix/store/zkrbj0xva1zaz9qphxkc8ja3b2yb3k7i-python3-3.12.10-env/lib/python3.12/site-packages/elftools/common/utils.py", line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>

cudaPackages_11.cudnn_samples
<pre>patching script interpreter paths in /nix/store/sg4mkliisivz4zihvzlf9l12nqmzdy72-cudnn_samples-9.9.0.52
Traceback (most recent call last):
  File "/nix/store/c9xjq9g2hk1zdfq296graj6ifvnx8064-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 462, in <module>
    with open_elf(interpreter_path) as interpreter:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/v0vy1c59f0vf71h64caw17hzymvg0zms-python3-3.12.10/lib/python3.12/contextlib.py", line 137, in __enter__
    return next(self.gen)
           ^^^^^^^^^^^^^^
  File "/nix/store/c9xjq9g2hk1zdfq296graj6ifvnx8064-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf", line 30, in open_elf
    yield ELFFile(stream)
          ^^^^^^^^^^^^^^^
  File "/nix/store/zkrbj0xva1zaz9qphxkc8ja3b2yb3k7i-python3-3.12.10-env/lib/python3.12/site-packages/elftools/elf/elffile.py", line 73, in __init__
    self._identify_file()
  File "/nix/store/zkrbj0xva1zaz9qphxkc8ja3b2yb3k7i-python3-3.12.10-env/lib/python3.12/site-packages/elftools/elf/elffile.py", line 631, in _identify_file
    elf_assert(magic == b'\x7fELF', 'Magic number does not match')
  File "/nix/store/zkrbj0xva1zaz9qphxkc8ja3b2yb3k7i-python3-3.12.10-env/lib/python3.12/site-packages/elftools/common/utils.py", line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
  File "/nix/store/zkrbj0xva1zaz9qphxkc8ja3b2yb3k7i-python3-3.12.10-env/lib/python3.12/site-packages/elftools/common/utils.py", line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>
