From: "Meliketoaste" <emilnord77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Fixed file location maybe?
Date: Sat, 10 Feb 2024 18:41:37 +0000
Message-ID: <287838.patch.f69dd3bf9229@nixpkgs.nixlore.dev>
In-Reply-To: <287838@nixpkgs.nixlore.dev>
References: <287838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287838/commits/f69dd3bf9229d33de81b1f0dba93993135dfde8a
X-GitHub-Login: Meliketoaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sesh/default.nix | 23 +++++++++++++++++++++++
 pkgs/tools/misc/sesh/default.nix | 24 ------------------------
 pkgs/top-level/all-packages.nix  |  2 --
 3 files changed, 23 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/se/sesh/default.nix
 delete mode 100644 pkgs/tools/misc/sesh/default.nix

diff --git a/pkgs/by-name/se/sesh/default.nix b/pkgs/by-name/se/sesh/default.nix
new file mode 100644
index 000000000000..bc3b22a81017
--- /dev/null
+++ b/pkgs/by-name/se/sesh/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "sesh";
+  version = "be2badd29206f66803b76b62b23f6f5e05befe08";
+
+  src = fetchFromGitHub {
+    owner = "joshmedeski";
+    repo = "sesh";
+    rev = "be2badd29206f66803b76b62b23f6f5e05befe08";
+    sha256 = "sha256-8gn4YdKHurPbPuJ+AeCB7x9IDxTtHGpYUZCKlSdujcs=";
+  };
+
+  vendorHash = "sha256-zt1/gE4bVj+3yr9n0kT2FMYMEmiooy3k1lQ77rN6sTk=";
+
+  meta = with lib; {
+    description = "Smart session manager for the terminal.";
+    homepage = "https://github.com/joshmedeski/sesh";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Meliketoaste ];
+  };
+
+}
diff --git a/pkgs/tools/misc/sesh/default.nix b/pkgs/tools/misc/sesh/default.nix
deleted file mode 100644
index 86d42d4a68b5..000000000000
--- a/pkgs/tools/misc/sesh/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "sesh";
-  version = "be2badd29206f66803b76b62b23f6f5e05befe08";
-
-  src = fetchFromGitHub {
-    owner = "joshmedeski";
-    repo = "sesh";
-    rev = "be2badd29206f66803b76b62b23f6f5e05befe08";
-    sha256 = "sha256-8gn4YdKHurPbPuJ+AeCB7x9IDxTtHGpYUZCKlSdujcs=";
-  };
-
-  vendorHash = "sha256-zt1/gE4bVj+3yr9n0kT2FMYMEmiooy3k1lQ77rN6sTk=";
-
-  meta = with lib; {
-    description = "Smart session manager for the terminal.";
-    homepage = "https://github.com/joshmedeski/sesh";
-    license = licenses.mit;
-    maintainers = with maintainers;
-      [ Meliketoaste ];
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a741549c5cc6..869b115d5a1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29755,8 +29755,6 @@ with pkgs;
 
   scowl = callPackage ../data/misc/scowl { };
 
-  sesh = callPackage ../tools/misc/sesh { };
-
   seshat = callPackage ../data/fonts/seshat { };
 
   session-desktop = callPackage ../applications/networking/instant-messengers/session-desktop { };
