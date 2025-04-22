From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sipsak: 4.1.2.1 -> 4.5.12.1
Date: Tue, 22 Apr 2025 08:19:07 +0000
Message-ID: <400772.patch.ec038e960e0d@nixpkgs.nixlore.dev>
In-Reply-To: <400772@nixpkgs.nixlore.dev>
References: <400772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400772/commits/ec038e960e0d689a00b00979a61b22968120b3ff
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sipsak/package.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/si/sipsak/package.nix b/pkgs/by-name/si/sipsak/package.nix
index 9302326748fc..218dba28b369 100644
--- a/pkgs/by-name/si/sipsak/package.nix
+++ b/pkgs/by-name/si/sipsak/package.nix
@@ -5,11 +5,12 @@
   autoreconfHook,
   c-ares,
   openssl ? null,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "sipsak";
-  version = "4.1.2.1";
+  version = "4.5.12.1";
 
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [
@@ -26,17 +27,21 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "sipwise";
     repo = "sipsak";
-    rev = "mr${version}";
-    hash = "sha256-y9P6t3xjazRNT6lDZAx+CttdyXruC6Q14b8XF9loeU4=";
+    tag = "mr${finalAttrs.version}";
+    hash = "sha256-j4KF87krXvY2pcepEYRRxtadV8QxHRGICK6VrmXw5BQ=";
   };
 
-  meta = with lib; {
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
     homepage = "https://github.com/sipwise/sipsak";
     description = "SIP Swiss army knife";
     license = lib.licenses.gpl2Plus;
-    maintainers = with maintainers; [ sheenobu ];
-    platforms = with platforms; unix;
+    maintainers = with lib.maintainers; [ sheenobu ];
+    platforms = with lib.platforms; unix;
     mainProgram = "sipsak";
   };
 
-}
+})
