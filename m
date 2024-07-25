From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/35] pigeon: move to by-name
Date: Thu, 25 Jul 2024 20:40:09 +0000
Message-ID: <329997.patch.13cd4d68642d@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/13cd4d68642dcf85295dbd991f5ce1fb5815abdd
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pigeon/package.nix        | 29 +++++++++++++++++++++++
 pkgs/development/tools/pigeon/default.nix | 29 -----------------------
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 29 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/pi/pigeon/package.nix
 delete mode 100644 pkgs/development/tools/pigeon/default.nix

diff --git a/pkgs/by-name/pi/pigeon/package.nix b/pkgs/by-name/pi/pigeon/package.nix
new file mode 100644
index 000000000000..2277d4c3616a
--- /dev/null
+++ b/pkgs/by-name/pi/pigeon/package.nix
@@ -0,0 +1,29 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "pigeon";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "mna";
+    repo = "pigeon";
+    rev = "v${version}";
+    sha256 = "sha256-0Cp/OnFvVZj9UZgl3F5MCzemBaHI4smGWU46VQnhLOg=";
+  };
+
+  vendorHash = "sha256-JbBXRkxnB7LeeWdBLIQvyjvWo0zZ1EOuEUPXxHWiq+E=";
+
+  proxyVendor = true;
+
+  subPackages = [ "." ];
+
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/mna/pigeon";
+    description = "PEG parser generator for Go";
+    mainProgram = "pigeon";
+    maintainers = with lib.maintainers; [ zimbatm ];
+    license = with lib.licenses; [ bsd3 ];
+  };
+}
diff --git a/pkgs/development/tools/pigeon/default.nix b/pkgs/development/tools/pigeon/default.nix
deleted file mode 100644
index 2277d4c3616a..000000000000
--- a/pkgs/development/tools/pigeon/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "pigeon";
-  version = "1.1.0";
-
-  src = fetchFromGitHub {
-    owner = "mna";
-    repo = "pigeon";
-    rev = "v${version}";
-    sha256 = "sha256-0Cp/OnFvVZj9UZgl3F5MCzemBaHI4smGWU46VQnhLOg=";
-  };
-
-  vendorHash = "sha256-JbBXRkxnB7LeeWdBLIQvyjvWo0zZ1EOuEUPXxHWiq+E=";
-
-  proxyVendor = true;
-
-  subPackages = [ "." ];
-
-  doCheck = false;
-
-  meta = {
-    homepage = "https://github.com/mna/pigeon";
-    description = "PEG parser generator for Go";
-    mainProgram = "pigeon";
-    maintainers = with lib.maintainers; [ zimbatm ];
-    license = with lib.licenses; [ bsd3 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14f294ed04f8..b9c935753dfe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40091,8 +40091,6 @@ with pkgs;
 
   _3proxy = callPackage ../applications/networking/3proxy { };
 
-  pigeon = callPackage ../development/tools/pigeon { };
-
   weasis = callPackage ../by-name/we/weasis/package.nix {
     jre = jdk21;
   };
