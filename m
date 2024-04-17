From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jimtcl
Date: Wed, 17 Apr 2024 14:37:03 +0000
Message-ID: <304802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304802
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `pkgsStatic.jimtcl` but you must disable `SDLSupport` either by modifying the source file or by generating DRV with it disabled:
```
$ nix eval --apply 'x: (x.override {SDLSupport = false;}).drvPath' .#pkgsStatic.jimtcl                                                                                         
"/nix/store/walz5ii2in80afjj0l1p7ipcavypa2js-jimtcl-static-x86_64-unknown-linux-musl-0.82.drv"
$ nix build '/nix/store/walz5ii2in80afjj0l1p7ipcavypa2js-jimtcl-static-x86_64-unknown-linux-musl-0.82.drv^*'
```

### Build log

```
Running phase: unpackPhase
unpacking source archive /nix/store/af5m4by368aqbmn0ibfya0cm9c7hxlk9-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/sh"
configure flags: --prefix=/nix/store/pzpmb7mwhaq6fsica7p4847i9bz6fga6-jimtcl-static-x86_64-unknown-linux-musl-0.82 --with-ext=oo --with-ext=tree --with-ext=binary --with-ext=sqlite3 --with-ext=readline --with-ext=json --enable-utf8 --ipv6 --build=x86_64-unknown-linux-gnu --host=x86_64-unknown-linux-musl
Host System...x86_64-unknown-linux-musl
Build System...x86_64-unknown-linux-gnu
C compiler... x86_64-unknown-linux-musl-gcc -g -O2 
C++ compiler... x86_64-unknown-linux-musl-g++ -g -O2 
Build C compiler...false
Checking for stdlib.h...ok
Checking for restrict...ok
Checking for long long...ok
Checking for sizeof int...4
Checking whether the C compiler accepts -fno-unwind-tables...yes
Checking whether the C compiler accepts -fno-asynchronous-unwind-tables...yes
Checking for time.h...ok
Checking for sys/time.h...ok
Checking for sys/socket.h...ok
Checking for netinet/in.h...ok
Checking for arpa/inet.h...ok
Checking for netdb.h...ok
Checking for util.h...not found
Checking for pty.h...ok
Checking for sys/un.h...ok
Checking for dlfcn.h...ok
Checking for unistd.h...ok
Checking for dirent.h...ok
Checking for crt_externs.h...not found
Checking for execinfo.h...not found
Checking for sizeof time_t...8
Checking libs for inet_ntop...none needed
Checking libs for socket...none needed
Checking for ualarm...ok
Checking for lstat...ok
Checking for fork...ok
Checking for system...ok
Checking for select...ok
Checking for execvpe...ok
Checking for geteuid...ok
Checking for mkstemp...ok
Checking for isatty...ok
Checking for regcomp...ok
Checking for waitpid...ok
Checking for sigaction...ok
Checking for sys_signame...not found
Checking for sys_siglist...not found
Checking for isascii...ok
Checking for syslog...ok
Checking for opendir...ok
Checking for readlink...ok
Checking for sleep...ok
Checking for usleep...ok
Checking for pipe...ok
Checking for getaddrinfo...ok
Checking for utimes...ok
Checking for shutdown...ok
Checking for socketpair...ok
Checking for link...ok
Checking for symlink...ok
Checking for fsync...ok
Checking for dup...ok
Checking for umask...ok
Checking for localtime...ok
Checking for gmtime...ok
Checking for strptime...ok
Checking for realpath...ok
Checking for isinf...ok
Checking for isnan...ok
Checking for vfork...ok
Checking libs for backtrace...no
Checking libs for openpty...none needed
Checking for sysinfo...ok
Checking for struct sysinfo.uptime...ok
Checking for struct stat.st_mtimespec...not found
Checking for struct stat.st_mtim...ok
Checking for struct flock...ok
Checking for sys/types.h...(cached) ok
Checking if -D_FILE_OFFSET_BITS=64 is needed...no
Checking for fseeko...ok
Checking for ftello...ok
Checking for make...ok
Checking for asciidoc...ok
Checking for sed...ok
Checking for _NSGetEnviron...not found
Checking environ declared in unistd.h...yes
Checking for sys/types.h...(cached) ok
Checking for sys/stat.h...(cached) ok
Checking for mkdir with one arg...no
Checking for S_IXUSR...ok
Checking for S_IRWXG...ok
Checking for S_IRWXO...ok
Enabling UTF-8
Enabling math functions
Checking libs for sin...none needed
Enabling IPv6
Checking for pkg-config...0.29.2
Found compiler sysroot 
Checking for openssl ...not found
Checking for libssl ...not found
Checking for openssl/ssl.h...ok
Checking libs for ERR_error_string...-lcrypto
Checking libs for TLSv1_2_method...-lssl
Enabling SSL
Checking libs for TLS_method...none needed
Checking for termios.h...ok
Enabling line editing
Checking for inline support...yes
Enabling references
Building static library
Extension oo...enabled
Extension tree...enabled
Extension pack...enabled
Extension binary...enabled
Checking for sqlite3 ...not found
Checking libs for sqlite3_prepare_v2...-lsqlite3
Extension sqlite3...enabled
Checking for readline ...not found
Checking libs for readline...no
Extension readline...
Error: dependencies not met
Try: 'configure --help' for options
```

### Additional context

I managed to ensure that it won't be building shared version and that I can get so far with this patch:
```diff
diff --git a/pkgs/development/interpreters/jimtcl/default.nix b/pkgs/development/interpreters/jimtcl/default.nix
index c5ea2f3ec026..d92ef921bbd5 100644
--- a/pkgs/development/interpreters/jimtcl/default.nix
+++ b/pkgs/development/interpreters/jimtcl/default.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, targetPlatform
 
 , asciidoc
 , pkg-config
@@ -43,7 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]);
 
   configureFlags = [
-    "--shared"
     "--with-ext=oo"
     "--with-ext=tree"
     "--with-ext=binary"
@@ -52,7 +52,10 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-ext=json"
     "--enable-utf8"
     "--ipv6"
-  ] ++ (lib.optional SDLSupport "--with-ext=sdl");
+  ]
+  ++ (lib.optional SDLSupport "--with-ext=sdl")
+  ++ (lib.optional (!targetPlatform.isStatic) "--shared");
+  dontAddStaticConfigureFlags = true;
 
   enableParallelBuilding = true;
 ```

The issue is that I can't get further. What is weird is that if I attempt to check pkg-config manually, it correctly detects dependencies, but in the configure, it fails as missing.

### Notify maintainers

@dbohdan @fgaz @vrthra 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.4, NixOS, 24.05 (Uakari), 24.05.20240412.cfd6b5f`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `not found`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304802
