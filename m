From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openarena
Date: Sat, 04 Jan 2025 19:46:57 +0000
Message-ID: <370954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370954
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build openarena
2. Fails to build with the below. Might be another gcc 14 thing.

## Build log

Build Log
```
code/renderergl2/tr_extensions.c: In function 'GLimp_InitExtraExtensions':
code/renderergl2/tr_extensions.c:221:39: error: assignment to 'void (*)(GLenum,  GLint *, GLsizei *, GLsizei)' {aka 'void (*)(unsigned int,  int *, int *, int)'} from incompatible pointer type 'void (*)(GLenum,  const GLint *, const GLsizei *, GLsizei)' {aka 'void (*)(unsigned int,  const int *, const int *, int)'} [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  221 |                 qglMultiDrawArraysEXT = (PFNGLMULTIDRAWARRAYSEXTPROC) SDL_GL_GetProcAddress("glMultiDrawArraysEXT");
      |                                       ^
code/renderergl2/tr_extensions.c:222:41: error: assignment to 'void (*)(GLenum,  const GLsizei *, GLenum,  const GLvoid **, GLsizei)' {aka 'void (*)(unsigned int,  const int *, unsigned int,  const void **, int)'} from incompatible pointer type 'void (*)(GLenum,  const GLsizei *, GLenum,  const void * const*, GLsizei)' {aka 'void (*)(unsigned int,  const int *, unsigned int,  const void * const*, int)'} [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  222 |                 qglMultiDrawElementsEXT = (PFNGLMULTIDRAWELEMENTSEXTPROC) SDL_GL_GetProcAddress("glMultiDrawElementsEXT");
      |                                         ^
make[2]: *** [Makefile:2763: build/release-linux-x86_64/renderergl2/tr_extensions.o] Error 1
```
## Additional context

They say in upstream that this file needn't be built by default anyway: https://github.com/OpenArena/engine/issues/94

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.7, NixOS, 25.05 (Warbler), 25.05beta732261.6df24922a140`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@drupol & @wyvie

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370954
