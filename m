From: "Robin Appelman" <robin@icewind.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] to-html: 0.1.4 -> 0.1.5
Date: Mon, 01 Jan 2024 19:13:27 +0000
Message-ID: <278124.patch.7f7d67bb967a@nixpkgs.nixlore.dev>
In-Reply-To: <278124@nixpkgs.nixlore.dev>
References: <278124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278124/commits/7f7d67bb967a711e915ac2efc7401e2013bfb5d7
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/to-html/cargo-lock.patch | 22 ++++++++++++++++++++++
 pkgs/tools/text/to-html/default.nix      |  8 +++++---
 2 files changed, 27 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/tools/text/to-html/cargo-lock.patch

diff --git a/pkgs/tools/text/to-html/cargo-lock.patch b/pkgs/tools/text/to-html/cargo-lock.patch
new file mode 100644
index 000000000000..e5aaa1eab706
--- /dev/null
+++ b/pkgs/tools/text/to-html/cargo-lock.patch
@@ -0,0 +1,22 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 48cd347..24663f7 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -13,7 +13,7 @@ dependencies = [
+ 
+ [[package]]
+ name = "ansi-to-html"
+-version = "0.2.0"
++version = "0.2.1"
+ dependencies = [
+  "insta",
+  "once_cell",
+@@ -489,7 +489,7 @@ dependencies = [
+ 
+ [[package]]
+ name = "to-html"
+-version = "0.1.4"
++version = "0.1.5"
+ dependencies = [
+  "ansi-to-html",
+  "basic-toml",
diff --git a/pkgs/tools/text/to-html/default.nix b/pkgs/tools/text/to-html/default.nix
index 0b49fd8be2b1..c890a3e6fa16 100644
--- a/pkgs/tools/text/to-html/default.nix
+++ b/pkgs/tools/text/to-html/default.nix
@@ -4,17 +4,19 @@
 }:
 
 rustPlatform.buildRustPackage rec {
-  version = "0.1.4";
+  version = "0.1.5";
   pname = "to-html";
 
   src = fetchFromGitHub {
     owner = "Aloso";
     repo = "to-html";
     rev = "v${version}";
-    hash = "sha256-zkTBjsMFhRz7lVRh8i+XkaJ/qWmTAMPnkH5aDhbHf8U=";
+    hash = "sha256-NNukUzL6S+Vc57OUYt6wcQU7zvCZplQfFWeIB0KEeZo=";
   };
 
-  cargoHash = "sha256-hXc+lB3DKnRZkp1U5wW/vPKSZ0c1UknQCAxDfE7Eubg=";
+  cargoHash = "sha256-1E6HawenMSRtgOoGcp8m3iTAg8B/Jce84vpo/tFl6Jc=";
+
+  cargoPatches = [ ./cargo-lock.patch ];
 
   # Requires external resources
   doCheck = false;
