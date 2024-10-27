From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] trayscale: adopt
Date: Sun, 27 Oct 2024 11:37:50 +0000
Message-ID: <351632.patch.06b9d0a57e20@nixpkgs.nixlore.dev>
In-Reply-To: <351632@nixpkgs.nixlore.dev>
References: <351632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351632/commits/06b9d0a57e207b1edf79b6d6af0cd0339eabe91b
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/trayscale/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/trayscale/default.nix b/pkgs/applications/networking/trayscale/default.nix
index 5014db1cdc20..9fa5c40e073f 100644
--- a/pkgs/applications/networking/trayscale/default.nix
+++ b/pkgs/applications/networking/trayscale/default.nix
@@ -45,13 +45,13 @@ buildGoModule rec {
     gappsWrapperArgs+=(--prefix PATH : "${tailscale}/bin")
   '';
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/DeedleFake/trayscale/releases/tag/${src.rev}";
     description = "Unofficial GUI wrapper around the Tailscale CLI client";
     homepage = "https://github.com/DeedleFake/trayscale";
-    license = licenses.mit;
-    maintainers = [ ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sikmir ];
     mainProgram = "trayscale";
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 }
