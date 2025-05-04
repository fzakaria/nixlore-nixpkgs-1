From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] signal-cli: add meta.sourceProvenance
Date: Sun, 04 May 2025 09:50:59 +0000
Message-ID: <404080.patch.33790087edbf@nixpkgs.nixlore.dev>
In-Reply-To: <404080@nixpkgs.nixlore.dev>
References: <404080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404080/commits/33790087edbf230b15ce4ff4aa1faeb9ae1827ab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d491e9b2fada2d96e0d2d2aaaa420fa7365cffa9)
---
 pkgs/by-name/si/signal-cli/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/si/signal-cli/package.nix b/pkgs/by-name/si/signal-cli/package.nix
index b2bcc4de188d..0448ecb7bd32 100644
--- a/pkgs/by-name/si/signal-cli/package.nix
+++ b/pkgs/by-name/si/signal-cli/package.nix
@@ -64,13 +64,14 @@ stdenv.mkDerivation rec {
     signal-cli --version
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/AsamK/signal-cli";
     description = "Command-line and dbus interface for communicating with the Signal messaging service";
     mainProgram = "signal-cli";
     changelog = "https://github.com/AsamK/signal-cli/blob/v${version}/CHANGELOG.md";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ ivan ];
-    platforms = platforms.all;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ ivan ];
+    platforms = lib.platforms.all;
   };
 }
