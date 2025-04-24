From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] deja-dup: set restic command path
Date: Thu, 24 Apr 2025 03:29:17 +0000
Message-ID: <401308.patch.a5babff99dbc@nixpkgs.nixlore.dev>
In-Reply-To: <401308@nixpkgs.nixlore.dev>
References: <401308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401308/commits/a5babff99dbce389d02555095b831bd7c5933b1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for the restic backend introduced in 48.0
---
 pkgs/by-name/de/deja-dup/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/deja-dup/package.nix b/pkgs/by-name/de/deja-dup/package.nix
index df9febeb2170..d9440fd85cce 100644
--- a/pkgs/by-name/de/deja-dup/package.nix
+++ b/pkgs/by-name/de/deja-dup/package.nix
@@ -22,6 +22,7 @@
   json-glib,
   duplicity,
   rclone,
+  restic,
   nix-update-script,
 }:
 
@@ -68,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     "-Dduplicity_command=${lib.getExe duplicity}"
     "-Drclone_command=${lib.getExe rclone}"
+    (lib.mesonOption "restic_command" (lib.getExe restic))
   ];
 
   preFixup = ''
