From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cosmic-session: remove `with lib`
Date: Sun, 23 Mar 2025 07:05:59 +0000
Message-ID: <392291.patch.dc1675f8bd98@nixpkgs.nixlore.dev>
In-Reply-To: <392291@nixpkgs.nixlore.dev>
References: <392291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392291/commits/dc1675f8bd9853f2379ea69d813e16af5feb25bc
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-session/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
index f7669874ff15..92f8bc2b56e4 100644
--- a/pkgs/by-name/co/cosmic-session/package.nix
+++ b/pkgs/by-name/co/cosmic-session/package.nix
@@ -51,16 +51,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.providedSessions = [ "cosmic" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/pop-os/cosmic-session";
     description = "Session manager for the COSMIC desktop environment";
-    license = licenses.gpl3Only;
+    license = lib.licenses.gpl3Only;
     mainProgram = "cosmic-session";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       a-kenji
       nyabinary
       thefossguy
     ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 })
