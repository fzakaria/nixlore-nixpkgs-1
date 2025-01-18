From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] rc-9front: do not assume /usr/bin/env instead import from coreutils and add package tests
Date: Sat, 18 Jan 2025 19:16:19 +0000
Message-ID: <374868.patch.194d71957e86@nixpkgs.nixlore.dev>
In-Reply-To: <374868@nixpkgs.nixlore.dev>
References: <374868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374868/commits/194d71957e86d894d8aa42bf65f2e7ec80a913ba
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rc-9front/package.nix | 36 +++++++++++++++++++++++----
 pkgs/by-name/rc/rc-9front/path.patch  | 13 ----------
 2 files changed, 31 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/by-name/rc/rc-9front/path.patch

diff --git a/pkgs/by-name/rc/rc-9front/package.nix b/pkgs/by-name/rc/rc-9front/package.nix
index 995aa8e35b6a..9b921013babd 100644
--- a/pkgs/by-name/rc/rc-9front/package.nix
+++ b/pkgs/by-name/rc/rc-9front/package.nix
@@ -5,6 +5,11 @@
   unstableGitUpdater,
   byacc,
   installShellFiles,
+  coreutils,
+  # for tests only
+  rc-9front,
+  runCommand,
+  nawk,
 }:
 
 stdenv.mkDerivation {
@@ -25,7 +30,15 @@ stdenv.mkDerivation {
     installShellFiles
   ];
   enableParallelBuilding = true;
-  patches = [ ./path.patch ];
+  # Rc bootstraps the new $path by hardcoding a common list
+  # of binary locations common to most POSIX-y systems.
+  # On NixOS the average $PATH is a lot more involved and
+  # as such the resulting environment that rcmain.unix dumps you
+  # into is not particularly useful. This patch instead makes
+  # rc bootstrap the new $path using the existing $PATH.
+  postPatch = ''
+    substituteInPlace ./rcmain.unix --replace-fail 'path=(. /bin /usr/bin /usr/local/bin)' 'path=`:{${coreutils}/bin/env echo -n $PATH}'
+  '';
   makeFlags = [ "PREFIX=$(out)" ];
 
   installPhase = ''
@@ -42,15 +55,28 @@ stdenv.mkDerivation {
   passthru = {
     shellPath = "/bin/rc";
     updateScript = unstableGitUpdater { shallowClone = false; };
+    tests = {
+      simple = runCommand "rc-test" { } ''
+        ${lib.getExe rc-9front} -c 'nl=`{echo} && \
+          res=`$nl{for(i in `{seq 1 10}) echo $i} && \
+          echo -n $res' >$out
+        [ "$(wc -l $out | ${lib.getExe nawk} '{ print $1 }' )" = 10 ]
+        [ "$(${lib.getExe nawk} '{ a=a+$1 } END{ print a }' < $out)" = "$((10+9+8+7+6+5+4+3+2+1))" ]
+      '';
+      path = runCommand "rc-path" { } ''
+        PATH='${coreutils}/bin:/a:/b:/c' ${lib.getExe rc-9front} -c 'echo $path(2-)' >$out
+        [ '/a /b /c' = "$(cat $out)" ]
+      '';
+    };
   };
 
-  meta = with lib; {
+  meta = {
     description = "9front shell";
     longDescription = "unix port of 9front rc";
     homepage = "http://shithub.us/cinap_lenrek/rc/HEAD/info.html";
-    license = licenses.mit;
-    maintainers = with maintainers; [ moody ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ moody ];
     mainProgram = "rc";
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/rc/rc-9front/path.patch b/pkgs/by-name/rc/rc-9front/path.patch
deleted file mode 100644
index 7deef2cebfcd..000000000000
--- a/pkgs/by-name/rc/rc-9front/path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/rcmain.unix b/rcmain.unix
-index 7ccbe1b..691f493 100644
---- a/rcmain.unix
-+++ b/rcmain.unix
-@@ -13,7 +13,7 @@ if(~ $rcname ?.out) prompt=('broken! ' '	')
- if(flag p) path=/bin
- if not {
- 	finit
--	if(~ $#path 0) path=(. /bin /usr/bin /usr/local/bin)
-+	if(~ $#path 0) path=`:{/usr/bin/env echo -n $PATH}
- }
- fn sigexit
- if(! ~ $#cflag 0){
