From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quodlibet: remove usage of with lib
Date: Sat, 21 Jun 2025 07:21:29 +0000
Message-ID: <418653.patch.06d80984c41e@nixpkgs.nixlore.dev>
In-Reply-To: <418653@nixpkgs.nixlore.dev>
References: <418653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418653/commits/06d80984c41e868df755322e0e484be0234c300d
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/quodlibet/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index 4d524b255fa4..a70360d0d324 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -171,7 +171,7 @@ python3.pkgs.buildPythonApplication {
     gappsWrapperArgs+=(--prefix PATH : ${kakasi}/bin)
   '';
 
-  meta = with lib; {
+  meta = {
     description = "GTK-based audio player written in Python, using the Mutagen tagging library";
     longDescription = ''
       Quod Libet is a GTK-based audio player written in Python, using
@@ -187,8 +187,8 @@ python3.pkgs.buildPythonApplication {
       & internet radio, and all major audio formats.
     '';
     homepage = "https://quodlibet.readthedocs.io/en/latest";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
       coroa
       pbogdan
     ];
