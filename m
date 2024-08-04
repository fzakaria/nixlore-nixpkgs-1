From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libtracefs: add updateScript
Date: Sun, 04 Aug 2024 07:43:44 +0000
Message-ID: <332184.patch.8d34d0e6a7b0@nixpkgs.nixlore.dev>
In-Reply-To: <332184@nixpkgs.nixlore.dev>
References: <332184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332184/commits/8d34d0e6a7b0a3fb7485828e9d01d14c65d48c2a
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/libtracefs/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/libtracefs/default.nix b/pkgs/os-specific/linux/libtracefs/default.nix
index 3d99466c8f34..19ab804e3242 100644
--- a/pkgs/os-specific/linux/libtracefs/default.nix
+++ b/pkgs/os-specific/linux/libtracefs/default.nix
@@ -15,6 +15,7 @@
 , bison
 , ninja
 , cunit
+, gitUpdater
 }:
 
 stdenv.mkDerivation rec {
@@ -52,6 +53,12 @@ stdenv.mkDerivation rec {
   doCheck = true;
   checkInputs = [ cunit ];
 
+  passthru.updateScript = gitUpdater {
+    # No nicer place to find latest release.
+    url = "https://git.kernel.org/pub/scm/libs/libtrace/libtracefs.git";
+    rev-prefix = "libtracefs-";
+  };
+
   meta = with lib; {
     description = "Linux kernel trace file system library";
     mainProgram = "sqlhist";
