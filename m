From: "griffi-gh" <griffi-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libsForQt5.kdb
Date: Sun, 09 Mar 2025 12:01:02 +0000
Message-ID: <388419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388419
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

build `kexi` (or `libsForQt5.kdb` directly)

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

(not build by hydra?)

### Link to Hydra build job

_No response_

### Relevant log output
```console
error: builder for '/nix/store/z96ff47r040jrzjzmswlzpyjv29yshnk-kdb-3.2.0.drv' failed with exit code 2;
       last 25 log lines:
       >       |                         ^~~~~~~~~~~
       > /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1553:20: note: 'std::enable_if_t' is only available from C++14 onwards
       >  1553 |         typename = std::enable_if_t<ConvertibleToU16StringView<T> && ConvertibleToU16StringView<U>>>
       >       |                    ^~~
       > /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1553:36: error: expected '>' before '<' token
       >  1553 |         typename = std::enable_if_t<ConvertibleToU16StringView<T> && ConvertibleToU16StringView<U>>>
       >       |                                    ^
       > /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1559:26: error: 'std::string_view' has not been declared
       >  1559 |     bool operator()(std::string_view lhs, std::string_view rhs) const {
       >       |                          ^~~~~~~~~~~
       > /nix/store/x4mxg72g9k7srfvp7pndgn7r92savaf6-icu4c-76.1-dev/include/unicode/ucol.h:1559:48: error: 'std::string_view' has not been declared
       >  1559 |     bool operator()(std::string_view lhs, std::string_view rhs) const {
       >       |                                                ^~~~~~~~~~~
       > /build/kdb-3.2.0/src/drivers/sqlite/icu/icu.cpp:49:3: warning: zero as null pointer constant [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wno-zero-as-null-pointer-constant-Wzero-as-null-pointer-constant8;;]
       >    49 |   SQLITE_EXTENSION_INIT1
       >       |   ^~~~~~~~~~~~~~~~~~~~~~
       > /build/kdb-3.2.0/src/drivers/sqlite/icu/icu.cpp: In function 'void icuLoadCollation(sqlite3_context*, int, sqlite3_value**)':
       > /build/kdb-3.2.0/src/drivers/sqlite/icu/icu.cpp:420:7: warning: unused parameter 'nArg' [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
       >   420 |   int nArg,
       >       |   ~~~~^~~~
       > make[2]: *** [src/drivers/sqlite/icu/CMakeFiles/kdb_sqlite_icu.dir/build.make:99: src/drivers/sqlite/icu/CMakeFiles/kdb_sqlite_icu.dir/icu.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:4632: src/drivers/sqlite/icu/CMakeFiles/kdb_sqlite_icu.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 51%] Built target KDb_autogen
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/z96ff47r040jrzjzmswlzpyjv29yshnk-kdb-3.2.0.drv'.
error: 1 dependencies of derivation '/nix/store/di3ddqkhyp88vsvm6gzi2czwbr92y66j-kexi-3.2.0.drv' failed to build
```
### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5, NixOS, 25.05 (Warbler), 25.05.20250303.ba487db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/nix/store/ngwfqia32h85kc9a2dn9g5qnqycd1j37-baloo-6.11.0/etc/xdg/nix/nix.conf:/nix/store/r69wihcprkcvlvd1fr9j5l6b1yzcp6qh-plasma-workspace-6.3.2/etc/xdg/nix/nix.conf:/nix/store/p7d5xqaxcyzfp7kfj02zh0jg1xff26qk-kglobalacceld-6.3.2/etc/xdg/nix/nix.conf:/nix/store/ngwfqia32h85kc9a2dn9g5qnqycd1j37-baloo-6.11.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/nix/store/r69wihcprkcvlvd1fr9j5l6b1yzcp6qh-plasma-workspace-6.3.2/etc/xdg/nix/nix.conf:/nix/store/p7d5xqaxcyzfp7kfj02zh0jg1xff26qk-kglobalacceld-6.3.2/etc/xdg/nix/nix.conf:/nix/store/ngwfqia32h85kc9a2dn9g5qnqycd1j37-baloo-6.11.0/etc/xdg/nix/nix.conf:/nix/store/r69wihcprkcvlvd1fr9j5l6b1yzcp6qh-plasma-workspace-6.3.2/etc/xdg/nix/nix.conf:/nix/store/p7d5xqaxcyzfp7kfj02zh0jg1xff26qk-kglobalacceld-6.3.2/etc/xdg/nix/nix.conf:/nix/store/ngwfqia32h85kc9a2dn9g5qnqycd1j37-baloo-6.11.0/etc/xdg/nix/nix.conf:/home/user/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zm68nasdmai8qzgzlb55m10mrl93dzqd-lix-2.91.1/share`
 - nixpkgs: `/nix/store/jk6xpbfh10gz6q5cqw8b2f7xk0pl7hkv-source`

### Notify maintainers
@zraexy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/388419
