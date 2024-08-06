From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super-productivity: 9.0.5 -> 10.0.10
Date: Tue, 06 Aug 2024 09:17:23 +0000
Message-ID: <332671.patch.8976590945a5@nixpkgs.nixlore.dev>
In-Reply-To: <332671@nixpkgs.nixlore.dev>
References: <332671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332671/commits/8976590945a58c10e3fa18ea32422d0a3d543039
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/super-productivity/default.nix             | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/office/super-productivity/default.nix b/pkgs/applications/office/super-productivity/default.nix
index 4883af59286a..548a63ad14ec 100644
--- a/pkgs/applications/office/super-productivity/default.nix
+++ b/pkgs/applications/office/super-productivity/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "super-productivity";
-  version = "9.0.5";
+  version = "10.0.10";
 
   src = fetchurl {
     url = "https://github.com/johannesjo/super-productivity/releases/download/v${version}/superProductivity-${version}.AppImage";
-    sha256 = "sha256-eNAoLcQWnsTDA7sG8i0Ur9BZ+pNt4AK1GOppFCD1ZGg=";
+    hash = "sha256-wtkuxkWEyOwWjA4/0SmhBLsZaPIU149YX7EjluTRnSs=";
     name = "${pname}-${version}.AppImage";
   };
 
@@ -40,12 +40,13 @@ stdenv.mkDerivation rec {
       --add-flags $out/share/${pname}/resources/app.asar
   '';
 
-  meta = with lib; {
+  meta = {
     description = "To Do List / Time Tracker with Jira Integration";
     homepage = "https://super-productivity.com";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ offline ];
+    maintainers = with lib.maintainers; [ offline ];
     mainProgram = "super-productivity";
+    sourceProvenance = with lib.sourceTypes;[ binaryNativeCode ];
   };
 }
