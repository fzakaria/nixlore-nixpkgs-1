From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pflogsumm: move to pkgs/by-name
Date: Thu, 20 Feb 2025 00:17:06 +0000
Message-ID: <383517.patch.8ee076f18886@nixpkgs.nixlore.dev>
In-Reply-To: <383517@nixpkgs.nixlore.dev>
References: <383517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383517/commits/8ee076f1888620d9a97c499d31d3291c83c5182b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pf/pflogsumm/package.nix   | 42 +++++++++++++++++++++++++
 pkgs/servers/mail/postfix/pflogsumm.nix | 42 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 42 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/pf/pflogsumm/package.nix
 delete mode 100644 pkgs/servers/mail/postfix/pflogsumm.nix

diff --git a/pkgs/by-name/pf/pflogsumm/package.nix b/pkgs/by-name/pf/pflogsumm/package.nix
new file mode 100644
index 000000000000..bc5624b52e83
--- /dev/null
+++ b/pkgs/by-name/pf/pflogsumm/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchurl,
+  perlPackages,
+}:
+
+perlPackages.buildPerlPackage rec {
+  pname = "pflogsumm";
+  version = "1.1.3";
+
+  src = fetchurl {
+    url = "https://jimsun.linxnet.com/downloads/${pname}-${version}.tar.gz";
+    sha256 = "0hkim9s5f1yg5sfs5048jydhy3sbxafls496wcjk0cggxb113py4";
+  };
+
+  outputs = [
+    "out"
+    "man"
+  ];
+  buildInputs = [ perlPackages.DateCalc ];
+
+  preConfigure = ''
+    touch Makefile.PL
+  '';
+  doCheck = false;
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    mv "pflogsumm.pl" "$out/bin/pflogsumm"
+
+    mkdir -p "$out/share/man/man1"
+    mv "pflogsumm.1" "$out/share/man/man1"
+  '';
+
+  meta = {
+    homepage = "http://jimsun.linxnet.com/postfix_contrib.html";
+    maintainers = with lib.maintainers; [ schneefux ];
+    description = "Postfix activity overview";
+    mainProgram = "pflogsumm";
+    license = lib.licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/servers/mail/postfix/pflogsumm.nix b/pkgs/servers/mail/postfix/pflogsumm.nix
deleted file mode 100644
index bc5624b52e83..000000000000
--- a/pkgs/servers/mail/postfix/pflogsumm.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  fetchurl,
-  perlPackages,
-}:
-
-perlPackages.buildPerlPackage rec {
-  pname = "pflogsumm";
-  version = "1.1.3";
-
-  src = fetchurl {
-    url = "https://jimsun.linxnet.com/downloads/${pname}-${version}.tar.gz";
-    sha256 = "0hkim9s5f1yg5sfs5048jydhy3sbxafls496wcjk0cggxb113py4";
-  };
-
-  outputs = [
-    "out"
-    "man"
-  ];
-  buildInputs = [ perlPackages.DateCalc ];
-
-  preConfigure = ''
-    touch Makefile.PL
-  '';
-  doCheck = false;
-
-  installPhase = ''
-    mkdir -p "$out/bin"
-    mv "pflogsumm.pl" "$out/bin/pflogsumm"
-
-    mkdir -p "$out/share/man/man1"
-    mv "pflogsumm.1" "$out/share/man/man1"
-  '';
-
-  meta = {
-    homepage = "http://jimsun.linxnet.com/postfix_contrib.html";
-    maintainers = with lib.maintainers; [ schneefux ];
-    description = "Postfix activity overview";
-    mainProgram = "pflogsumm";
-    license = lib.licenses.gpl2Plus;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0bd2628fd7d1..bd2907109199 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11448,8 +11448,6 @@ with pkgs;
     tbb = tbb_2021_11;
   };
 
-  pflogsumm = callPackage ../servers/mail/postfix/pflogsumm.nix { };
-
   system-sendmail = lowPrio (callPackage ../servers/mail/system-sendmail { });
 
   # PulseAudio daemons
