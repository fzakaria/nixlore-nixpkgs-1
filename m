From: "bolives-hax" <bolives-hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Bootstrap tools cross add s390x
Date: Mon, 05 Aug 2024 11:36:38 +0000
Message-ID: <332462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332462
X-GitHub-Login: bolives-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This commit aims to add support for the native s390x-linux stdenv
so that nix builds can be run natively as opposed to needing to be
cross-compiled. 



This is realized by adding the hydra bootstrap thunk
as well as by fixing the dynamic linker path in the corresponding bintools wrapper.

## Things done

In order to test if the proposed changes would actually enable
native compilation on s390x-linux I attemped to build gnu-hello like
suggested in `maintainers/scripts/bootstrap-files/README.md` which 

```nix
(import nixpkgs {system="s390x-linux";}).hello
```
worked/failed on these platform(s):
  - [x] s390x-linux (native s390x host) **works**
  - [ ] s390x-linux (binfmt) **fails** due to coreutils tests failing  
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
  - [x] `sandbox = true`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/332462
base-commit: bd155530d32f2186b12082b05c8b08032fc969e1
