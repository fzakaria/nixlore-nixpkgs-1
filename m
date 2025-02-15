From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] easyroam-connect-desktop: remove with lib
Date: Sat, 15 Feb 2025 01:35:48 +0000
Message-ID: <382189.patch.9f0853804998@nixpkgs.nixlore.dev>
In-Reply-To: <382189@nixpkgs.nixlore.dev>
References: <382189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382189/commits/9f0853804998c8b6faf1239786b2a154183873ff
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easyroam-connect-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ea/easyroam-connect-desktop/package.nix b/pkgs/by-name/ea/easyroam-connect-desktop/package.nix
index 3befba9a5211..5053779b9c09 100644
--- a/pkgs/by-name/ea/easyroam-connect-desktop/package.nix
+++ b/pkgs/by-name/ea/easyroam-connect-desktop/package.nix
@@ -61,15 +61,15 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Manage and install your easyroam WiFi profiles";
     mainProgram = "easyroam_connect_desktop";
     longDescription = ''
       Using this software you can easily connect your device to eduroam® by simply logging in with your DFN-AAI account.
     '';
     homepage = "https://easyroam.de";
-    license = licenses.unfree;
-    maintainers = with maintainers; [
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
       shadows_withal
       MarchCraft
     ];
