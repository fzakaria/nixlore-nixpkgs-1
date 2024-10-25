From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] doctave: move to by-name
Date: Fri, 25 Oct 2024 12:42:21 +0000
Message-ID: <351161.patch.febbf089dd84@nixpkgs.nixlore.dev>
In-Reply-To: <351161@nixpkgs.nixlore.dev>
References: <351161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351161/commits/febbf089dd845640ec008ee743531d9874be1177
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/doctave/cargo-lock.patch             | 11 -------
 pkgs/applications/misc/doctave/default.nix    | 31 -------------------
 pkgs/by-name/do/doctave/cargo-lock.patch      | 11 +++++++
 pkgs/by-name/do/doctave/package.nix           | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ---
 5 files changed, 42 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/applications/misc/doctave/cargo-lock.patch
 delete mode 100644 pkgs/applications/misc/doctave/default.nix
 create mode 100644 pkgs/by-name/do/doctave/cargo-lock.patch
 create mode 100644 pkgs/by-name/do/doctave/package.nix

diff --git a/pkgs/applications/misc/doctave/cargo-lock.patch b/pkgs/applications/misc/doctave/cargo-lock.patch
deleted file mode 100644
index b9b7797bc350..000000000000
--- a/pkgs/applications/misc/doctave/cargo-lock.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -295,7 +295,7 @@ dependencies = [
- 
- [[package]]
- name = "doctave"
--version = "0.4.0"
-+version = "0.4.2"
- dependencies = [
-  "alphanumeric-sort",
-  "ascii",
diff --git a/pkgs/applications/misc/doctave/default.nix b/pkgs/applications/misc/doctave/default.nix
deleted file mode 100644
index 8ddbe3a126e1..000000000000
--- a/pkgs/applications/misc/doctave/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, rustPlatform, fetchFromGitHub, stdenv, CoreServices }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "doctave";
-  version = "0.4.2";
-
-  src = fetchFromGitHub {
-    owner = "doctave";
-    repo = pname;
-    rev = version;
-    sha256 = "1780pqvnlbxxhm7rynnysqr0vihdkwmc6rmgp43bmj1k18ar4qgj";
-  };
-
-  # Cargo.lock is outdated
-  cargoPatches = [ ./cargo-lock.patch ];
-
-  cargoHash = "sha256-keLcNttdM9JUnn3qi/bWkcObIHl3MRACDHKPSZuScOc=";
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    CoreServices
-  ];
-
-  meta = with lib; {
-    description = "Batteries-included developer documentation site generator";
-    homepage = "https://github.com/doctave/doctave";
-    changelog = "https://github.com/doctave/doctave/blob/${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
-    mainProgram = "doctave";
-  };
-}
diff --git a/pkgs/by-name/do/doctave/cargo-lock.patch b/pkgs/by-name/do/doctave/cargo-lock.patch
new file mode 100644
index 000000000000..b9b7797bc350
--- /dev/null
+++ b/pkgs/by-name/do/doctave/cargo-lock.patch
@@ -0,0 +1,11 @@
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -295,7 +295,7 @@ dependencies = [
+ 
+ [[package]]
+ name = "doctave"
+-version = "0.4.0"
++version = "0.4.2"
+ dependencies = [
+  "alphanumeric-sort",
+  "ascii",
diff --git a/pkgs/by-name/do/doctave/package.nix b/pkgs/by-name/do/doctave/package.nix
new file mode 100644
index 000000000000..00f480ff7016
--- /dev/null
+++ b/pkgs/by-name/do/doctave/package.nix
@@ -0,0 +1,31 @@
+{ lib, rustPlatform, fetchFromGitHub, stdenv, darwin, }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "doctave";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "doctave";
+    repo = pname;
+    rev = version;
+    sha256 = "1780pqvnlbxxhm7rynnysqr0vihdkwmc6rmgp43bmj1k18ar4qgj";
+  };
+
+  # Cargo.lock is outdated
+  cargoPatches = [ ./cargo-lock.patch ];
+
+  cargoHash = "sha256-keLcNttdM9JUnn3qi/bWkcObIHl3MRACDHKPSZuScOc=";
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.apple_sdk.frameworks.CoreServices
+  ];
+
+  meta = with lib; {
+    description = "Batteries-included developer documentation site generator";
+    homepage = "https://github.com/doctave/doctave";
+    changelog = "https://github.com/doctave/doctave/blob/${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ figsoda ];
+    mainProgram = "doctave";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c35b950a6813..ba822752c480 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6982,10 +6982,6 @@ with pkgs;
 
   dockbarx = callPackage ../applications/misc/dockbarx { };
 
-  doctave = callPackage ../applications/misc/doctave {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
   dog = callPackage ../tools/system/dog { };
 
   dogdns = callPackage ../tools/networking/dogdns {
