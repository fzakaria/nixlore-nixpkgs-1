From: "Enric Morales" <me@enric.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] lib25519: patch scripts to pull toolchain from environment variables
Date: Thu, 13 Jun 2024 17:37:43 +0000
Message-ID: <319618.patch.ba6d5cd12de0@nixpkgs.nixlore.dev>
In-Reply-To: <319618@nixpkgs.nixlore.dev>
References: <319618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319618/commits/ba6d5cd12de0b8f5eacf7371897dbbeeb6ba533e
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lib25519/environment-variable-tools.patch | 82 +++++++++++++++++++
 pkgs/by-name/li/lib25519/package.nix          |  2 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/li/lib25519/environment-variable-tools.patch

diff --git a/pkgs/by-name/li/lib25519/environment-variable-tools.patch b/pkgs/by-name/li/lib25519/environment-variable-tools.patch
new file mode 100644
index 000000000000..cedb8818de6d
--- /dev/null
+++ b/pkgs/by-name/li/lib25519/environment-variable-tools.patch
@@ -0,0 +1,82 @@
+diff --git a/configure b/configure
+index 04042b2..cd45046 100755
+--- a/configure
++++ b/configure
+@@ -207,17 +207,25 @@ for arch in sorted(os.listdir('compilers')):
+   if arch == 'default' or arch == host or arch.startswith('%s+' % host):
+     allarches += [arch]
+     compilers[arch] = []
+-    with open('compilers/%s' % arch) as f:
+-      for c in f.readlines():
+-        c = c.strip()
+-        cv = compilerversion(c)
+-        if cv == None:
+-          log('skipping %s compiler %s' % (arch,c))
+-          continue
+-        compilers[arch] += [c]
+-        cv = (c+'\n'+cv).strip().replace('\n','; ')
+-        compilerversionline[arch,c] = cv
+-        log('using %s compiler %s' % (arch,cv))
++    if c := os.getenv("CC"):
++      log('using default compiler %s' % c)
++      compilers[arch] += [c]
++      cv = compilerversion(c)
++      cv = (c+'\n'+cv).strip().replace('\n','; ')
++      compilerversionline[arch,c] = cv
++      log('using %s compiler %s' % (arch,cv))
++    else:
++      with open('compilers/%s' % arch) as f:
++        for c in f.readlines():
++          c = c.strip()
++          cv = compilerversion(c)
++          if cv == None:
++            log('skipping %s compiler %s' % (arch,c))
++            continue
++          compilers[arch] += [c]
++          cv = (c+'\n'+cv).strip().replace('\n','; ')
++          compilerversionline[arch,c] = cv
++          log('using %s compiler %s' % (arch,cv))
+ 
+ with open('build/%s/allarches' % host,'w') as f:
+   for arch in allarches:
+diff --git a/scripts-build/checkinsns b/scripts-build/checkinsns
+index 54fa4df..bb0b78d 100755
+--- a/scripts-build/checkinsns
++++ b/scripts-build/checkinsns
+@@ -214,7 +214,7 @@ def doit(d):
+ 
+   try:
+     # XXX: in principle should inspect raw insns for, e.g., EVEX vs. VEX
+-    p = subprocess.Popen(['objdump','-d','-M','intel-mnemonic','-M','intel','--no-show-raw-insn']+objs,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,universal_newlines=True)
++    p = subprocess.Popen([os.getenv("OBJDUMP", "objdump"),'-d','-M','intel-mnemonic','-M','intel','--no-show-raw-insn']+objs,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,universal_newlines=True)
+     out,err = p.communicate()
+     if err:
+       warn('objdump error: %s' % err)
+diff --git a/scripts-build/checknamespace b/scripts-build/checknamespace
+index ae11bed..19b749e 100755
+--- a/scripts-build/checknamespace
++++ b/scripts-build/checknamespace
+@@ -35,8 +35,9 @@ def doit(d):
+   obj2D = {}
+   obj2U = {}
+ 
++
+   try:
+-    p = subprocess.Popen(['nm','-ApP']+objs,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,universal_newlines=True)
++    p = subprocess.Popen([os.getenv("NM", "nm"),'-ApP']+objs,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,universal_newlines=True)
+     out,err = p.communicate()
+   except Exception as e:
+     warn('nm failure: %s' % e)
+diff --git a/scripts-build/staticlib b/scripts-build/staticlib
+index 7683233..0445bc3 100755
+--- a/scripts-build/staticlib
++++ b/scripts-build/staticlib
+@@ -3,6 +3,6 @@
+ lib="$1"
+ 
+ rm -f package/lib/"$lib".a
+-ar cr package/lib/"$lib".a ofiles/*.o
+-ranlib package/lib/"$lib".a || :
++${AR:-ar} cr package/lib/"$lib".a ofiles/*.o
++${RANLIB:-ranlib} package/lib/"$lib".a || :
+ chmod 644 package/lib/"$lib".a
diff --git a/pkgs/by-name/li/lib25519/package.nix b/pkgs/by-name/li/lib25519/package.nix
index 47b39baedecd..c647c0c156b4 100644
--- a/pkgs/by-name/li/lib25519/package.nix
+++ b/pkgs/by-name/li/lib25519/package.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation (prev: {
   # - `-Qunused-arguments` suppress clang warning
   env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.cc.isClang [ "-Qunused-arguments" ]);
 
+  patches = [ ./environment-variable-tools.patch ];
+
   nativeBuildInputs = [ python3 ];
   buildInputs = [
     librandombytes
