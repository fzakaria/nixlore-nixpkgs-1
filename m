From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] fnott: set `passthru.updateScript`
Date: Sun, 26 Nov 2023 16:14:33 +0000
Message-ID: <270182.patch.11d6013a2fcd@nixpkgs.nixlore.dev>
In-Reply-To: <270182@nixpkgs.nixlore.dev>
References: <270182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270182/commits/11d6013a2fcd8b48e0a7104141eb94431459c4ea
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/fnott/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/fnott/default.nix b/pkgs/applications/misc/fnott/default.nix
index e170e3c524b1..4f944862e317 100644
--- a/pkgs/applications/misc/fnott/default.nix
+++ b/pkgs/applications/misc/fnott/default.nix
@@ -1,5 +1,6 @@
 { stdenv
 , lib
+, gitUpdater
 , fetchFromGitea
 , pkg-config
 , meson
@@ -26,7 +27,7 @@ stdenv.mkDerivation rec {
     owner = "dnkl";
     repo = "fnott";
     rev = version;
-    sha256 = "sha256-8SKInlj54BP3Gn/DNVoLN62+Dfa8G5d/q2xGUXXdsjo=";
+    hash = "sha256-8SKInlj54BP3Gn/DNVoLN62+Dfa8G5d/q2xGUXXdsjo=";
   };
 
   depsBuildBuild = [
@@ -51,6 +52,8 @@ stdenv.mkDerivation rec {
     fcft
   ];
 
+  passthru.updateScript = gitUpdater { };
+
   meta = {
     homepage = "https://codeberg.org/dnkl/fnott";
     description = "Keyboard driven and lightweight Wayland notification daemon for wlroots-based compositors";
