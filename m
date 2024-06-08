From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xmonad-log: move to by-name
Date: Sat, 08 Jun 2024 12:33:13 +0000
Message-ID: <318266.patch.fa547edc6607@nixpkgs.nixlore.dev>
In-Reply-To: <318266@nixpkgs.nixlore.dev>
References: <318266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318266/commits/fa547edc660719b6593514ea551a49c341aa877f
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/xm/xmonad-log/package.nix | 25 +++++++++++++++++++++++++
 pkgs/tools/misc/xmonad-log/default.nix | 25 -------------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 25 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/xm/xmonad-log/package.nix
 delete mode 100644 pkgs/tools/misc/xmonad-log/default.nix

diff --git a/pkgs/by-name/xm/xmonad-log/package.nix b/pkgs/by-name/xm/xmonad-log/package.nix
new file mode 100644
index 000000000000..385d5edf90cf
--- /dev/null
+++ b/pkgs/by-name/xm/xmonad-log/package.nix
@@ -0,0 +1,25 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule {
+  pname = "xmonad-log";
+  version = "0.1.0-unstable-2024-06-14";
+
+  src = fetchFromGitHub {
+    owner = "xintron";
+    repo = "xmonad-log";
+    rev = "70c76d59c22cf5f412467cd42fa9ff34eeb2bd1b";
+    sha256 = "sha256-hDYb3mSX2+FX/2uazCKPXmNj0avDlutwSMjST7wLBVY=";
+  };
+
+  vendorHash = "sha256-58zK6t3rb+19ilaQaNgsMVFQBYKPIV40ww8klrGbpnw=";
+  proxyVendor = true;
+
+  meta = with lib; {
+    description = "xmonad DBus monitoring solution";
+    homepage = "https://github.com/xintron/xmonad-log";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ joko ];
+    mainProgram = "xmonad-log";
+  };
+}
diff --git a/pkgs/tools/misc/xmonad-log/default.nix b/pkgs/tools/misc/xmonad-log/default.nix
deleted file mode 100644
index 385d5edf90cf..000000000000
--- a/pkgs/tools/misc/xmonad-log/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule {
-  pname = "xmonad-log";
-  version = "0.1.0-unstable-2024-06-14";
-
-  src = fetchFromGitHub {
-    owner = "xintron";
-    repo = "xmonad-log";
-    rev = "70c76d59c22cf5f412467cd42fa9ff34eeb2bd1b";
-    sha256 = "sha256-hDYb3mSX2+FX/2uazCKPXmNj0avDlutwSMjST7wLBVY=";
-  };
-
-  vendorHash = "sha256-58zK6t3rb+19ilaQaNgsMVFQBYKPIV40ww8klrGbpnw=";
-  proxyVendor = true;
-
-  meta = with lib; {
-    description = "xmonad DBus monitoring solution";
-    homepage = "https://github.com/xintron/xmonad-log";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ joko ];
-    mainProgram = "xmonad-log";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ac8d35e86b8..2990f77a36c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35655,8 +35655,6 @@ with pkgs;
 
   xmobar = haskellPackages.xmobar.bin;
 
-  xmonad-log = callPackage ../tools/misc/xmonad-log { };
-
   xmonad-with-packages = callPackage ../applications/window-managers/xmonad/wrapper.nix {
     inherit (haskellPackages) ghcWithPackages;
     packages = _: [ haskellPackages.xmonad-contrib ];
