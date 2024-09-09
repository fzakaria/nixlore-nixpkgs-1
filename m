From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wakapi: move to by name
Date: Mon, 09 Sep 2024 13:22:01 +0000
Message-ID: <340779.patch.0c3a2265b186@nixpkgs.nixlore.dev>
In-Reply-To: <340779@nixpkgs.nixlore.dev>
References: <340779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340779/commits/0c3a2265b186d7ca7bec93c99d1e683bc0b51d6f
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wakapi/package.nix | 35 ++++++++++++++++++++++++++++++
 pkgs/tools/misc/wakapi/default.nix | 35 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 --
 3 files changed, 35 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/wa/wakapi/package.nix
 delete mode 100644 pkgs/tools/misc/wakapi/default.nix

diff --git a/pkgs/by-name/wa/wakapi/package.nix b/pkgs/by-name/wa/wakapi/package.nix
new file mode 100644
index 000000000000..8edcd7bef01f
--- /dev/null
+++ b/pkgs/by-name/wa/wakapi/package.nix
@@ -0,0 +1,35 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "wakapi";
+  version = "2.11.2";
+
+  src = fetchFromGitHub {
+    owner = "muety";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-lBjYtb64blFUH/iW/SmC4A7nX9asokvsNKu6QVYgmZ8=";
+  };
+
+  vendorHash = "sha256-Kt7RzAGZeLFhwvq+V6AK88rivqkoTE1Zep7NMh3BXXQ=";
+
+  # Not a go module required by the project, contains development utilities
+  excludedPackages = [ "scripts" ];
+
+  # Fix up reported version
+  postPatch = ''echo ${version} > version.txt'';
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = with lib; {
+    homepage = "https://wakapi.dev/";
+    changelog = "https://github.com/muety/wakapi/releases/tag/${version}";
+    description = "Minimalist self-hosted WakaTime-compatible backend for coding statistics";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ t4ccer ];
+    mainProgram = "wakapi";
+  };
+}
diff --git a/pkgs/tools/misc/wakapi/default.nix b/pkgs/tools/misc/wakapi/default.nix
deleted file mode 100644
index 8edcd7bef01f..000000000000
--- a/pkgs/tools/misc/wakapi/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "wakapi";
-  version = "2.11.2";
-
-  src = fetchFromGitHub {
-    owner = "muety";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-lBjYtb64blFUH/iW/SmC4A7nX9asokvsNKu6QVYgmZ8=";
-  };
-
-  vendorHash = "sha256-Kt7RzAGZeLFhwvq+V6AK88rivqkoTE1Zep7NMh3BXXQ=";
-
-  # Not a go module required by the project, contains development utilities
-  excludedPackages = [ "scripts" ];
-
-  # Fix up reported version
-  postPatch = ''echo ${version} > version.txt'';
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = with lib; {
-    homepage = "https://wakapi.dev/";
-    changelog = "https://github.com/muety/wakapi/releases/tag/${version}";
-    description = "Minimalist self-hosted WakaTime-compatible backend for coding statistics";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ t4ccer ];
-    mainProgram = "wakapi";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51d412ac45f7..857fc7711e00 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13733,8 +13733,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) OpenCL;
   };
 
-  wakapi = callPackage ../tools/misc/wakapi { };
-
   wambo = callPackage ../development/tools/wambo { };
 
   weather = callPackage ../applications/misc/weather { };
