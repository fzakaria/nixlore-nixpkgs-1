From: "firesquid6" <jdeiss06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] fix me being a dumbass
Date: Wed, 06 Mar 2024 01:07:40 +0000
Message-ID: <293622.patch.685f67c5d814@nixpkgs.nixlore.dev>
In-Reply-To: <293622@nixpkgs.nixlore.dev>
References: <293622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293622/commits/685f67c5d814d8892b06cce5f9baab01c8225e50
X-GitHub-Login: FireSquid6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotcopy/default.nix | 29 -----------------------------
 pkgs/by-name/do/dotcopy/package.nix | 29 +++++++++++++++++++++++++++++
 2 files changed, 29 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/by-name/do/dotcopy/default.nix
 create mode 100644 pkgs/by-name/do/dotcopy/package.nix

diff --git a/pkgs/by-name/do/dotcopy/default.nix b/pkgs/by-name/do/dotcopy/default.nix
deleted file mode 100644
index 4491e307902a..000000000000
--- a/pkgs/by-name/do/dotcopy/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, buildGoModule
-, fetchzip
-}:
-
-buildGoModule rec {
-  pname = "dotcopy";
-  version = "0.2.14";
-
-  src = fetchzip {
-    url = "https://github.com/FireSquid6/dotcopy/archive/refs/tags/v${version}.zip";
-    hash = "sha256-oVMsIZUJ7xOBwSlJF+RUIYG0dPMTZ3ftDd9cpRytl7w=";
-  };
-
-  doCheck = false;
-  vendorSha256 = null;
-
-  subPackages = [ "." ];
-
-  meta = with lib; {
-    description = "A linux dotfile manager";
-    homepage = "https://dotcopy.firesquid.co";
-    license = licenses.gpl3;
-    longDescription = ''
-      Dotcopy is a linux dotfile manager that allows you to "compile" your dotfiles to use the same template for multiple machines.
-    '';
-    maintainers = with maintainers; [ firesquid6 ];
-  };
-}
diff --git a/pkgs/by-name/do/dotcopy/package.nix b/pkgs/by-name/do/dotcopy/package.nix
new file mode 100644
index 000000000000..4491e307902a
--- /dev/null
+++ b/pkgs/by-name/do/dotcopy/package.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildGoModule
+, fetchzip
+}:
+
+buildGoModule rec {
+  pname = "dotcopy";
+  version = "0.2.14";
+
+  src = fetchzip {
+    url = "https://github.com/FireSquid6/dotcopy/archive/refs/tags/v${version}.zip";
+    hash = "sha256-oVMsIZUJ7xOBwSlJF+RUIYG0dPMTZ3ftDd9cpRytl7w=";
+  };
+
+  doCheck = false;
+  vendorSha256 = null;
+
+  subPackages = [ "." ];
+
+  meta = with lib; {
+    description = "A linux dotfile manager";
+    homepage = "https://dotcopy.firesquid.co";
+    license = licenses.gpl3;
+    longDescription = ''
+      Dotcopy is a linux dotfile manager that allows you to "compile" your dotfiles to use the same template for multiple machines.
+    '';
+    maintainers = with maintainers; [ firesquid6 ];
+  };
+}
