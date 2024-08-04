From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {gfortran{,48,49},gfortran{6..14}}: move to by-name
Date: Sun, 04 Aug 2024 00:22:01 +0000
Message-ID: <332112.patch.b747b8cf8e81@nixpkgs.nixlore.dev>
In-Reply-To: <332112@nixpkgs.nixlore.dev>
References: <332112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332112/commits/b747b8cf8e8193f263f8ce152448c73d01e0fd5d
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gfortran/package.nix   | 11 +++
 pkgs/by-name/gf/gfortran10/package.nix | 10 +++
 pkgs/by-name/gf/gfortran11/package.nix | 10 +++
 pkgs/by-name/gf/gfortran12/package.nix | 10 +++
 pkgs/by-name/gf/gfortran13/package.nix | 10 +++
 pkgs/by-name/gf/gfortran14/package.nix | 10 +++
 pkgs/by-name/gf/gfortran48/package.nix | 10 +++
 pkgs/by-name/gf/gfortran49/package.nix | 10 +++
 pkgs/by-name/gf/gfortran6/package.nix  | 10 +++
 pkgs/by-name/gf/gfortran7/package.nix  | 10 +++
 pkgs/by-name/gf/gfortran8/package.nix  | 10 +++
 pkgs/by-name/gf/gfortran9/package.nix  | 10 +++
 pkgs/top-level/all-packages.nix        | 97 --------------------------
 13 files changed, 121 insertions(+), 97 deletions(-)
 create mode 100644 pkgs/by-name/gf/gfortran/package.nix
 create mode 100644 pkgs/by-name/gf/gfortran10/package.nix
 create mode 100644 pkgs/by-name/gf/gfortran11/package.nix
 create mode 100644 pkgs/by-name/gf/gfortran12/package.nix
 create mode 100644 pkgs/by-name/gf/gfortran13/package.nix
 create mode 100644 pkgs/by-name/gf/gfortran14/package.nix
 create mode 100644 pkgs/by-name/gf/gfortran48/package.nix
 create mode 100644 pkgs/by-name/gf/gfortran49/package.nix
 create mode 100644 pkgs/by-name/gf/gfortran6/package.nix
 create mode 100644 pkgs/by-name/gf/gfortran7/package.nix
 create mode 100644 pkgs/by-name/gf/gfortran8/package.nix
 create mode 100644 pkgs/by-name/gf/gfortran9/package.nix

diff --git a/pkgs/by-name/gf/gfortran/package.nix b/pkgs/by-name/gf/gfortran/package.nix
new file mode 100644
index 000000000000..93b8c5a4906d
--- /dev/null
+++ b/pkgs/by-name/gf/gfortran/package.nix
@@ -0,0 +1,11 @@
+{ wrapCC, gcc }:
+# Use the same GCC version as the one from stdenv by default
+wrapCC (
+  gcc.cc.override {
+    name = "gfortran";
+    langFortran = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  }
+)
diff --git a/pkgs/by-name/gf/gfortran10/package.nix b/pkgs/by-name/gf/gfortran10/package.nix
new file mode 100644
index 000000000000..9cd90cd6f3b8
--- /dev/null
+++ b/pkgs/by-name/gf/gfortran10/package.nix
@@ -0,0 +1,10 @@
+{ wrapCC, gcc10 }:
+wrapCC (
+  gcc10.cc.override {
+    name = "gfortran";
+    langFortran = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  }
+)
diff --git a/pkgs/by-name/gf/gfortran11/package.nix b/pkgs/by-name/gf/gfortran11/package.nix
new file mode 100644
index 000000000000..d27a264fc529
--- /dev/null
+++ b/pkgs/by-name/gf/gfortran11/package.nix
@@ -0,0 +1,10 @@
+{ wrapCC, gcc11 }:
+wrapCC (
+  gcc11.cc.override {
+    name = "gfortran";
+    langFortran = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  }
+)
diff --git a/pkgs/by-name/gf/gfortran12/package.nix b/pkgs/by-name/gf/gfortran12/package.nix
new file mode 100644
index 000000000000..95280bb8761b
--- /dev/null
+++ b/pkgs/by-name/gf/gfortran12/package.nix
@@ -0,0 +1,10 @@
+{ wrapCC, gcc12 }:
+wrapCC (
+  gcc12.cc.override {
+    name = "gfortran";
+    langFortran = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  }
+)
diff --git a/pkgs/by-name/gf/gfortran13/package.nix b/pkgs/by-name/gf/gfortran13/package.nix
new file mode 100644
index 000000000000..71afda9d70f7
--- /dev/null
+++ b/pkgs/by-name/gf/gfortran13/package.nix
@@ -0,0 +1,10 @@
+{ wrapCC, gcc13 }:
+wrapCC (
+  gcc13.cc.override {
+    name = "gfortran";
+    langFortran = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  }
+)
diff --git a/pkgs/by-name/gf/gfortran14/package.nix b/pkgs/by-name/gf/gfortran14/package.nix
new file mode 100644
index 000000000000..a77d10196e48
--- /dev/null
+++ b/pkgs/by-name/gf/gfortran14/package.nix
@@ -0,0 +1,10 @@
+{ wrapCC, gcc14 }:
+wrapCC (
+  gcc14.cc.override {
+    name = "gfortran";
+    langFortran = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  }
+)
diff --git a/pkgs/by-name/gf/gfortran48/package.nix b/pkgs/by-name/gf/gfortran48/package.nix
new file mode 100644
index 000000000000..e31c9d0c6ebd
--- /dev/null
+++ b/pkgs/by-name/gf/gfortran48/package.nix
@@ -0,0 +1,10 @@
+{ wrapCC, gcc48 }:
+wrapCC (
+  gcc48.cc.override {
+    name = "gfortran";
+    langFortran = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  }
+)
diff --git a/pkgs/by-name/gf/gfortran49/package.nix b/pkgs/by-name/gf/gfortran49/package.nix
new file mode 100644
index 000000000000..8016f9ff42ba
--- /dev/null
+++ b/pkgs/by-name/gf/gfortran49/package.nix
@@ -0,0 +1,10 @@
+{ wrapCC, gcc49 }:
+wrapCC (
+  gcc49.cc.override {
+    name = "gfortran";
+    langFortran = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  }
+)
diff --git a/pkgs/by-name/gf/gfortran6/package.nix b/pkgs/by-name/gf/gfortran6/package.nix
new file mode 100644
index 000000000000..c6a91e99bf54
--- /dev/null
+++ b/pkgs/by-name/gf/gfortran6/package.nix
@@ -0,0 +1,10 @@
+{ wrapCC, gcc6 }:
+wrapCC (
+  gcc6.cc.override {
+    name = "gfortran";
+    langFortran = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  }
+)
diff --git a/pkgs/by-name/gf/gfortran7/package.nix b/pkgs/by-name/gf/gfortran7/package.nix
new file mode 100644
index 000000000000..311b7e6b90a7
--- /dev/null
+++ b/pkgs/by-name/gf/gfortran7/package.nix
@@ -0,0 +1,10 @@
+{ wrapCC, gcc7 }:
+wrapCC (
+  gcc7.cc.override {
+    name = "gfortran";
+    langFortran = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  }
+)
diff --git a/pkgs/by-name/gf/gfortran8/package.nix b/pkgs/by-name/gf/gfortran8/package.nix
new file mode 100644
index 000000000000..0d0e03c7bb0b
--- /dev/null
+++ b/pkgs/by-name/gf/gfortran8/package.nix
@@ -0,0 +1,10 @@
+{ wrapCC, gcc8 }:
+wrapCC (
+  gcc8.cc.override {
+    name = "gfortran";
+    langFortran = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  }
+)
diff --git a/pkgs/by-name/gf/gfortran9/package.nix b/pkgs/by-name/gf/gfortran9/package.nix
new file mode 100644
index 000000000000..9fce86338bcd
--- /dev/null
+++ b/pkgs/by-name/gf/gfortran9/package.nix
@@ -0,0 +1,10 @@
+{ wrapCC, gcc9 }:
+wrapCC (
+  gcc9.cc.override {
+    name = "gfortran";
+    langFortran = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ea869ed21a37..8788bc2e96ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15220,103 +15220,6 @@ with pkgs;
 
   gcc_latest = gcc14;
 
-  # Use the same GCC version as the one from stdenv by default
-  gfortran = wrapCC (gcc.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  });
-
-  gfortran48 = wrapCC (gcc48.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  });
-
-  gfortran49 = wrapCC (gcc49.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  });
-
-  gfortran6 = wrapCC (gcc6.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  });
-
-  gfortran7 = wrapCC (gcc7.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  });
-
-  gfortran8 = wrapCC (gcc8.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  });
-
-  gfortran9 = wrapCC (gcc9.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  });
-
-  gfortran10 = wrapCC (gcc10.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  });
-
-  gfortran11 = wrapCC (gcc11.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  });
-
-  gfortran12 = wrapCC (gcc12.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  });
-
-  gfortran13 = wrapCC (gcc13.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  });
-
-  gfortran14 = wrapCC (gcc14.cc.override {
-    name = "gfortran";
-    langFortran = true;
-    langCC = false;
-    langC = false;
-    profiledCompiler = false;
-  });
-
   libgccjit = gcc.cc.override {
     name = "libgccjit";
     langFortran = false;
