From: "Enric Morales" <me@enric.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] lib25519: replace compiler command to fix cross- and native compiling
Date: Thu, 13 Jun 2024 17:37:49 +0000
Message-ID: <319618.patch.407a7cd0d019@nixpkgs.nixlore.dev>
In-Reply-To: <319618@nixpkgs.nixlore.dev>
References: <319618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319618/commits/407a7cd0d019f056198174901cc7b4e1f70aff15
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lib25519/environment-variable-tools.patch | 78 ++++++-------------
 pkgs/by-name/li/lib25519/package.nix          | 44 +++--------
 2 files changed, 33 insertions(+), 89 deletions(-)

diff --git a/pkgs/by-name/li/lib25519/environment-variable-tools.patch b/pkgs/by-name/li/lib25519/environment-variable-tools.patch
index cedb8818de6d..121055201b01 100644
--- a/pkgs/by-name/li/lib25519/environment-variable-tools.patch
+++ b/pkgs/by-name/li/lib25519/environment-variable-tools.patch
@@ -1,69 +1,35 @@
 diff --git a/configure b/configure
-index 04042b2..cd45046 100755
+index 04042b2..30d1ea9 100755
 --- a/configure
 +++ b/configure
-@@ -207,17 +207,25 @@ for arch in sorted(os.listdir('compilers')):
-   if arch == 'default' or arch == host or arch.startswith('%s+' % host):
-     allarches += [arch]
-     compilers[arch] = []
--    with open('compilers/%s' % arch) as f:
--      for c in f.readlines():
--        c = c.strip()
--        cv = compilerversion(c)
--        if cv == None:
--          log('skipping %s compiler %s' % (arch,c))
--          continue
--        compilers[arch] += [c]
--        cv = (c+'\n'+cv).strip().replace('\n','; ')
--        compilerversionline[arch,c] = cv
--        log('using %s compiler %s' % (arch,cv))
-+    if c := os.getenv("CC"):
-+      log('using default compiler %s' % c)
-+      compilers[arch] += [c]
-+      cv = compilerversion(c)
-+      cv = (c+'\n'+cv).strip().replace('\n','; ')
-+      compilerversionline[arch,c] = cv
-+      log('using %s compiler %s' % (arch,cv))
-+    else:
-+      with open('compilers/%s' % arch) as f:
-+        for c in f.readlines():
-+          c = c.strip()
-+          cv = compilerversion(c)
-+          if cv == None:
-+            log('skipping %s compiler %s' % (arch,c))
-+            continue
-+          compilers[arch] += [c]
-+          cv = (c+'\n'+cv).strip().replace('\n','; ')
-+          compilerversionline[arch,c] = cv
-+          log('using %s compiler %s' % (arch,cv))
- 
- with open('build/%s/allarches' % host,'w') as f:
-   for arch in allarches:
-diff --git a/scripts-build/checkinsns b/scripts-build/checkinsns
-index 54fa4df..bb0b78d 100755
---- a/scripts-build/checkinsns
-+++ b/scripts-build/checkinsns
-@@ -214,7 +214,7 @@ def doit(d):
- 
-   try:
-     # XXX: in principle should inspect raw insns for, e.g., EVEX vs. VEX
--    p = subprocess.Popen(['objdump','-d','-M','intel-mnemonic','-M','intel','--no-show-raw-insn']+objs,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,universal_newlines=True)
-+    p = subprocess.Popen([os.getenv("OBJDUMP", "objdump"),'-d','-M','intel-mnemonic','-M','intel','--no-show-raw-insn']+objs,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,universal_newlines=True)
-     out,err = p.communicate()
-     if err:
-       warn('objdump error: %s' % err)
+@@ -210,6 +210,17 @@ for arch in sorted(os.listdir('compilers')):
+     with open('compilers/%s' % arch) as f:
+       for c in f.readlines():
+         c = c.strip()
++        if env_cc := os.getenv('CC'):
++          c_as_list= c.split()
++          # check if the compiler we're testing has the name inside the last
++          # part of the CC env var
++          # i.e. gcc == x86_64-linux-unknown-gnu-gcc
++          # or gcc == gcc
++          if c_as_list[0] == env_cc.split("-")[-1]:
++            c_as_list[0] = env_cc
++          c = ' '.join(c_as_list)
++          log('patched command as %s' % c)
++
+         cv = compilerversion(c)
+         if cv == None:
+           log('skipping %s compiler %s' % (arch,c))
 diff --git a/scripts-build/checknamespace b/scripts-build/checknamespace
-index ae11bed..19b749e 100755
+index ae11bed..bd9cb85 100755
 --- a/scripts-build/checknamespace
 +++ b/scripts-build/checknamespace
-@@ -35,8 +35,9 @@ def doit(d):
-   obj2D = {}
+@@ -36,7 +36,7 @@ def doit(d):
    obj2U = {}
  
-+
    try:
 -    p = subprocess.Popen(['nm','-ApP']+objs,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,universal_newlines=True)
-+    p = subprocess.Popen([os.getenv("NM", "nm"),'-ApP']+objs,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,universal_newlines=True)
++    p = subprocess.Popen([os.getenv('NM', 'nm'),'-ApP']+objs,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,universal_newlines=True)
      out,err = p.communicate()
    except Exception as e:
      warn('nm failure: %s' % e)
diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
index 818adddc0b9c..888643415921 100644
--- a/pkgs/by-name/li/lib25519/package.nix
+++ b/pkgs/by-name/li/lib25519/package.nix
@@ -5,7 +5,7 @@
   fetchzip,
   librandombytes,
   libcpucycles,
-  system ? builtins.currentSystem 
+  system ? builtins.currentSystem,
 }:
 stdenv.mkDerivation (prev: {
   pname = "lib25519";
@@ -20,29 +20,21 @@ stdenv.mkDerivation (prev: {
     patchShebangs configure
     patchShebangs scripts-build
   '';
-  #doInstallCheck = true;
+  doInstallCheck = true;
   installCheckPhase = ''
     $out/bin/lib25519-test
   '';
 
   # NOTE: lib25519 uses a custom Python `./configure`: it does not expect standard
   # autoconfig --build --host etc. arguments: disable
-  configurePlatforms = [ ];
-
-   # configurePhase = ''
-   #  runHook preConfigure
-   #  pwd; ./configure --host=${system} --prefix=$out 
-   #  # pwd; ./configure --host=arm64 --prefix=$out 
-   #  # echo "ISTHISBEINGCALLED"; ./configure --prefix=$out 
-   #  runHook postConfigure
-   # '';
-
-  # NOTE: the librandombytes library has required specific CFLAGS defined:
-  # https://randombytes.cr.yp.to/librandombytes-20240318/compilers/default.html
-  # - `-Qunused-arguments` suppress clang warning
-  env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.cc.isClang [ "-Qunused-arguments" ]);
+  # Pass the hostPlatform string
+  configurePhase = ''
+    runHook preConfigure
+    ./configure --host=${system} --prefix=$out
+    runHook postConfigure
+  '';
 
-  # patches = [ ./environment-variable-tools.patch ];
+  patches = [ ./environment-variable-tools.patch ];
 
   nativeBuildInputs = [ python3 ];
   buildInputs = [
@@ -67,21 +59,7 @@ stdenv.mkDerivation (prev: {
       imadnyc
       jleightcap
     ];
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-      "armv7a-linux"
-      "aarch64-linux"
-      # Cannot support 32 bit MIPS because options in libcpucycles only supports mips64: https://cpucycles.cr.yp.to/libcpucycles-20240318/cpucycles/options.html
-      "mips64-linux"
-      "mips64el-linux"
-      # powerpc-linux (32 bits) is supported by upstream project but not by nix
-      "powerpc64-linux"
-      "powerpc64le-linux"
-      "riscv32-linux"
-      "riscv64-linux"
-      "s390x-linux"
-      # Upstream package supports sparc, but nix does not
-    ] ++ lib.platforms.darwin; # Work on MacOS X mentioned: https://randombytes.cr.yp.to/download.html
+    # This supports whatever platforms libcpucycles supports
+    inherit (libcpucycles.meta) platforms;
   };
 })
