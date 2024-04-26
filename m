From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/29] hammer package
Date: Fri, 26 Apr 2024 21:48:56 +0000
Message-ID: <307074.patch.9537f7ace06e@nixpkgs.nixlore.dev>
In-Reply-To: <307074@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074/commits/9537f7ace06e6c5a6568e8c048b071c58c89edb3
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temp-throttle/package.nix | 25 +++++++++++++----------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/te/temp-throttle/package.nix b/pkgs/by-name/te/temp-throttle/package.nix
index b0632744a754..4641b41e2d19 100644
--- a/pkgs/by-name/te/temp-throttle/package.nix
+++ b/pkgs/by-name/te/temp-throttle/package.nix
@@ -4,27 +4,30 @@ let
   version = "3.01";
 in
 stdenv.mkDerivation {
-  inherit version;
   pname = "temp-throttle";
+  inherit version;
   src = fetchFromGitHub {
     owner = "Sepero";
     repo = "temp-throttle";
     rev = "v${version}";
     sha256 = "sha256-dprVBzjLbytCb6eo656XWjF0klMy3zej7FCI9fUYAmg=";
   };
-  meta = with lib; {
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/etc
+    mv usr/sbin/temp-throttle $out/bin/
+    mv etc/temp-throttle.conf $out/etc/temp-throttle.conf.example
+
+    runHook postInstall
+  '';
+  meta = {
     homepage = "https://github.com/Sepero/temp-throttle";
     description = "Linux shell script for throttling system CPU frequency based on a desired maximum temperature";
     mainProgram = "temp-throttle";
-    license = licenses.gpl2;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ Sepero ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ Sepero ];
   };
-
-  installPhase = ''
-    mkdir -p $out/bin $out/etc
-    cp usr/sbin/temp-throttle $out/bin/
-    cp etc/temp-throttle.conf $out/etc/temp-throttle.conf.example
-  '';
 }
 
