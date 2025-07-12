From: "langsjo" <104687438+langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raysession: add legacy-cgi to dependencies
Date: Sat, 12 Jul 2025 10:45:18 +0000
Message-ID: <424559.patch.1f010285ae0b@nixpkgs.nixlore.dev>
In-Reply-To: <424559@nixpkgs.nixlore.dev>
References: <424559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424559/commits/1f010285ae0b50d845acd6ba3229d2da136fe488
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/raysession/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/audio/raysession/default.nix b/pkgs/applications/audio/raysession/default.nix
index ad6ae6e03dd9..789c31cdb725 100644
--- a/pkgs/applications/audio/raysession/default.nix
+++ b/pkgs/applications/audio/raysession/default.nix
@@ -8,6 +8,7 @@
   which,
   bash,
   qt5,
+  legacy-cgi,
 }:
 
 buildPythonApplication rec {
@@ -42,6 +43,7 @@ buildPythonApplication rec {
   dependencies = [
     pyliblo3
     pyqt5
+    legacy-cgi # Remove when upstream has new release with the fix
   ];
 
   dontWrapQtApps = true; # The program is a python script.
