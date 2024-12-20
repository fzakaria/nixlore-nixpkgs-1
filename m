From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] edb: remove usage of with lib;
Date: Fri, 20 Dec 2024 17:33:47 +0000
Message-ID: <366875.patch.35daaa722171@nixpkgs.nixlore.dev>
In-Reply-To: <366875@nixpkgs.nixlore.dev>
References: <366875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366875/commits/35daaa722171d66b72d1946ef9506cf45cc38670
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/edb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/edb/default.nix b/pkgs/development/tools/misc/edb/default.nix
index e7e7de50e427..1bdea24604dd 100644
--- a/pkgs/development/tools/misc/edb/default.nix
+++ b/pkgs/development/tools/misc/edb/default.nix
@@ -53,12 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p src/qhexview/.git lib/gdtoa-desktop/.git
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Cross platform AArch32/x86/x86-64 debugger";
     mainProgram = "edb";
     homepage = "https://github.com/eteran/edb-debugger";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
       lihop
       maxxk
     ];
