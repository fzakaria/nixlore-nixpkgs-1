From: "savedram" <michael.savedra@ovo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] clipse:refactor
Date: Tue, 05 Mar 2024 16:49:49 +0000
Message-ID: <293538.patch.972bdbadc071@nixpkgs.nixlore.dev>
In-Reply-To: <293538@nixpkgs.nixlore.dev>
References: <293538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293538/commits/972bdbadc071eeef61f1bbca53aebcae1723da61
X-GitHub-Login: savedra1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/clipse/default.nix | 24 -----------------------
 pkgs/applications/misc/clipse/package.nix | 24 +++++++++++++++++++++++
 2 files changed, 24 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/applications/misc/clipse/default.nix
 create mode 100644 pkgs/applications/misc/clipse/package.nix

diff --git a/pkgs/applications/misc/clipse/default.nix b/pkgs/applications/misc/clipse/default.nix
deleted file mode 100644
index 917a2eae0561..000000000000
--- a/pkgs/applications/misc/clipse/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule {
-  pname = "clipse";
-  version = "0.0.6";
-
-  src = fetchFromGitHub {
-    owner = "savedra1";
-    repo = "clipse";
-    rev = "v0.0.6";
-    hash = "sha256-zCsSfnZbhOYe1ysnGFO6VYZKVYCNZY0DvP2FB3EXFDM=";
-  };
-
-  vendorHash = "sha256-GIUEx4h3xvLySjBAQKajby2cdH8ioHkv8aPskHN0V+w=";
-
-  meta = with lib; {
-    description = "A useful clipboard manager TUI for Unix.";
-    homepage = "https://github.com/savedra1/clipse";
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ "savedra1" ];
-    mainProgram = "clipse";
-  };
-}
diff --git a/pkgs/applications/misc/clipse/package.nix b/pkgs/applications/misc/clipse/package.nix
new file mode 100644
index 000000000000..917a2eae0561
--- /dev/null
+++ b/pkgs/applications/misc/clipse/package.nix
@@ -0,0 +1,24 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule {
+  pname = "clipse";
+  version = "0.0.6";
+
+  src = fetchFromGitHub {
+    owner = "savedra1";
+    repo = "clipse";
+    rev = "v0.0.6";
+    hash = "sha256-zCsSfnZbhOYe1ysnGFO6VYZKVYCNZY0DvP2FB3EXFDM=";
+  };
+
+  vendorHash = "sha256-GIUEx4h3xvLySjBAQKajby2cdH8ioHkv8aPskHN0V+w=";
+
+  meta = with lib; {
+    description = "A useful clipboard manager TUI for Unix.";
+    homepage = "https://github.com/savedra1/clipse";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ "savedra1" ];
+    mainProgram = "clipse";
+  };
+}
