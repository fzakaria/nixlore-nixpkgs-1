From: "fionera" <fionera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tini: Build failure with pkgsMusl / pkgsStatic
Date: Mon, 17 Feb 2025 20:59:53 +0000
Message-ID: <382933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382933
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug
Definition for `pkgsStatic.tini` fails to build.


### Steps to reproduce

Try to build `pkgsStatic.tini`

### Expected behaviour

Build works

### Screenshots

_No response_

### Relevant log output

```console

/build/source/src/tini.c: In function 'print_usage':
/build/source/src/tini.c:227:36: error: implicit declaration of function 'basename' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  227 |         fprintf(file, "%s (%s)\n", basename(name), TINI_VERSION_STRING);
      |                                    ^~~~~~~~
/build/source/src/tini.c:227:25: error: format '%s' expects argument of type 'char *', but argument 3 has type 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wformat=-Werror=format=8;;]
  227 |         fprintf(file, "%s (%s)\n", basename(name), TINI_VERSION_STRING);
      |                        ~^          ~~~~~~~~~~~~~~
      |                         |          |
      |                         char *     int
      |                        %d
/build/source/src/tini.c:232:32: error: format '%s' expects argument of type 'char *', but argument 3 has type 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wformat=-Werror=format=8;;]
  232 |         fprintf(file, "Usage: %s [OPTIONS] PROGRAM -- [ARGS] | --version\n\n", basename(name));
      |                               ~^                                               ~~~~~~~~~~~~~~
      |                                |                                               |
      |                                char *                                          int
      |                               %d
/build/source/src/tini.c:234:90: error: format '%s' expects argument of type 'char *', but argument 3 has type 'int' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wformat=-Werror=format=8;;]
  234 |         fprintf(file, "Execute a program under the supervision of a valid init process (%s)\n\n", basename(name));
      |                                                                                         ~^        ~~~~~~~~~~~~~~
      |                                                                                          |        |
      |                                                                                          char *   int
      |                                                                                         %d
cc1: all warnings being treated as errors
make[2]: *** [CMakeFiles/tini.dir/build.make:76: CMakeFiles/tini.dir/src/tini.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:83: CMakeFiles/tini.dir/all] Error 2
make: *** [Makefile:156: all] Error 2

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10, NixOS, 24.11 (Vicuna), 24.11.20250118.6a3ae7a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/store/n67nldl8x3f44w9mvk5zvij0q1rwnsmq-source`


### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/382933
