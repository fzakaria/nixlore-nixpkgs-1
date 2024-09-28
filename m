From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emplace: move to by-name; nixfmt
Date: Sat, 28 Sep 2024 01:44:17 +0000
Message-ID: <344984.patch.0be1e6623c3f@nixpkgs.nixlore.dev>
In-Reply-To: <344984@nixpkgs.nixlore.dev>
References: <344984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344984/commits/0be1e6623c3f9ed6e33fba5340f5d6a7c16dc7c8
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emplace/package.nix           | 27 +++++++++++++++++++
 .../package-management/emplace/default.nix    | 23 ----------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 27 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/em/emplace/package.nix
 delete mode 100644 pkgs/tools/package-management/emplace/default.nix

diff --git a/pkgs/by-name/em/emplace/package.nix b/pkgs/by-name/em/emplace/package.nix
new file mode 100644
index 000000000000..0d01f308947a
--- /dev/null
+++ b/pkgs/by-name/em/emplace/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "emplace";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "tversteeg";
+    repo = "emplace";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-FZ+lvf5HRSruUdmkm/Hqz0aRa95SjfIa43WQczRCGNg=";
+  };
+
+  cargoHash = "sha256-0bKLN0l3ldHJizqWuSoBUxQ8I114BQz6ZTtsro3eYEI=";
+
+  meta = {
+    description = "Mirror installed software on multiple machines";
+    homepage = "https://github.com/tversteeg/emplace";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
+    mainProgram = "emplace";
+  };
+}
diff --git a/pkgs/tools/package-management/emplace/default.nix b/pkgs/tools/package-management/emplace/default.nix
deleted file mode 100644
index 2bf3d67443ed..000000000000
--- a/pkgs/tools/package-management/emplace/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, rustPlatform, fetchFromGitHub }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "emplace";
-  version = "1.6.0";
-
-  src = fetchFromGitHub {
-    owner = "tversteeg";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-FZ+lvf5HRSruUdmkm/Hqz0aRa95SjfIa43WQczRCGNg=";
-  };
-
-  cargoHash = "sha256-0bKLN0l3ldHJizqWuSoBUxQ8I114BQz6ZTtsro3eYEI=";
-
-  meta = with lib; {
-    description = "Mirror installed software on multiple machines";
-    homepage = "https://github.com/tversteeg/emplace";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ Br1ght0ne ];
-    mainProgram = "emplace";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 05c5985bd5c9..8213607e2cfc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3526,8 +3526,6 @@ with pkgs;
 
   sedutil = callPackage ../tools/security/sedutil { };
 
-  emplace = callPackage ../tools/package-management/emplace { };
-
   enchive = callPackage ../tools/security/enchive { };
 
   enjarify = callPackage ../tools/misc/enjarify { };
