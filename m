From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcircuit: fix build with gcc 14
Date: Thu, 22 May 2025 14:19:32 +0000
Message-ID: <409783.patch.c8f63b2a825e@nixpkgs.nixlore.dev>
In-Reply-To: <409783@nixpkgs.nixlore.dev>
References: <409783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409783/commits/c8f63b2a825e77eb4f5d0015921cceaaf6f83e5c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c06a4060f2a5516ca478ff7f819fd15f94395a50)
---
 .../xcircuit/declare-missing-prototype.patch  | 24 +++++++++++++++++++
 pkgs/by-name/xc/xcircuit/package.nix          |  5 ++++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/xc/xcircuit/declare-missing-prototype.patch

diff --git a/pkgs/by-name/xc/xcircuit/declare-missing-prototype.patch b/pkgs/by-name/xc/xcircuit/declare-missing-prototype.patch
new file mode 100644
index 000000000000..3c155ee70573
--- /dev/null
+++ b/pkgs/by-name/xc/xcircuit/declare-missing-prototype.patch
@@ -0,0 +1,24 @@
+From 323c4c437b0eb027ac5acbd2d0c5b6d62a38befb Mon Sep 17 00:00:00 2001
+From: Florian Weimer <fweimer@redhat.com>
+Date: Tue, 11 Apr 2023 09:03:09 +0200
+Subject: [PATCH] Declare UDrawXAt in prototypes.h
+
+This avoids an implicit function declaration in functions.c for
+HAVE_CAIRO.  Future compilers will not accept such implicit function
+declarations by default, leading to a build failure.
+---
+ prototypes.h | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/prototypes.h b/prototypes.h
+index d577c854c48eddf1b9d086294930c714d69b7af5..5ec4b272722fd658253b70a3fe211c65881075a5 100644
+--- a/prototypes.h
++++ b/prototypes.h
+@@ -431,6 +431,7 @@ extern void UDrawSimpleLine(XPoint *, XPoint *);
+ extern void UDrawLine(XPoint *, XPoint *);
+ extern void UDrawCircle(XPoint *, u_char);
+ extern void UDrawX(labelptr);
++extern void UDrawXAt(XPoint *);
+ extern void UDrawXDown(labelptr);
+ extern int  toplevelwidth(objinstptr, short *);
+ extern int  toplevelheight(objinstptr, short *);
diff --git a/pkgs/by-name/xc/xcircuit/package.nix b/pkgs/by-name/xc/xcircuit/package.nix
index 7fb29d3f0f6a..f0593eb8bb64 100644
--- a/pkgs/by-name/xc/xcircuit/package.nix
+++ b/pkgs/by-name/xc/xcircuit/package.nix
@@ -38,6 +38,11 @@ stdenv.mkDerivation {
     "--with-ngspice=${lib.getBin ngspice}/bin/ngspice"
   ];
 
+  patches = [
+    # fix compilation with GCC 14
+    ./declare-missing-prototype.patch
+  ];
+
   buildInputs = with xorg; [
     cairo
     ghostscript
