From: "Luna Simons" <luna@bddvlpr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schemat: init at 0.2.9-unstable-2024-08-20
Date: Wed, 21 Aug 2024 13:43:59 +0000
Message-ID: <336329.patch.6cd8512e7b66@nixpkgs.nixlore.dev>
In-Reply-To: <336329@nixpkgs.nixlore.dev>
References: <336329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336329/commits/6cd8512e7b6632faa283670a5bd64d82b575f06a
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sc/schemat/enable-error_in_core.patch     | 10 +++++++
 pkgs/by-name/sc/schemat/package.nix           | 30 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/sc/schemat/enable-error_in_core.patch
 create mode 100644 pkgs/by-name/sc/schemat/package.nix

diff --git a/pkgs/by-name/sc/schemat/enable-error_in_core.patch b/pkgs/by-name/sc/schemat/enable-error_in_core.patch
new file mode 100644
index 000000000000..966162d80a03
--- /dev/null
+++ b/pkgs/by-name/sc/schemat/enable-error_in_core.patch
@@ -0,0 +1,10 @@
+diff --git a/src/main.rs b/src/main.rs
+index eddf879..3465aa7 100644
+--- a/src/main.rs
++++ b/src/main.rs
+@@ -1,4 +1,4 @@
+-#![feature(allocator_api, iter_intersperse)]
++#![feature(allocator_api, iter_intersperse, error_in_core)]
+ 
+ mod ast;
+ mod context;
diff --git a/pkgs/by-name/sc/schemat/package.nix b/pkgs/by-name/sc/schemat/package.nix
new file mode 100644
index 000000000000..edd05e903aa6
--- /dev/null
+++ b/pkgs/by-name/sc/schemat/package.nix
@@ -0,0 +1,30 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+}:
+rustPlatform.buildRustPackage {
+  name = "schemat";
+  version = "0.2.9-unstable-2024-08-20";
+
+  src = fetchFromGitHub {
+    owner = "raviqqe";
+    repo = "schemat";
+    rev = "9dc2265aec54273c0abc8f60aba4c94408129006";
+    hash = "sha256-2nIzM6qW4lJCF8vg3q4NaBSlO5HttRTYyLN5KQMoRVs=";
+  };
+
+  cargoHash = "sha256-/CH3KFd4r2hwLu1UeEfpKknmIZ/Ls4/EtkLAs+EdSfk=";
+
+  RUSTC_BOOTSTRAP = true;
+
+  patches = [ ./enable-error_in_core.patch ];
+
+  meta = {
+    description = "Code formatter for Scheme, Lisp, and any S-expressions";
+    homepage = "https://github.com/raviqqe/schemat";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ bddvlpr ];
+    mainProgram = "schemat";
+  };
+}
