From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clockify: fomat
Date: Wed, 18 Dec 2024 12:04:39 +0000
Message-ID: <366126.patch.aed5169ad4c4@nixpkgs.nixlore.dev>
In-Reply-To: <366126@nixpkgs.nixlore.dev>
References: <366126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366126/commits/aed5169ad4c42542047eee9d3c74a06b26989b04
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clockify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clockify/package.nix b/pkgs/by-name/cl/clockify/package.nix
index 54824d13ef60..94791ff6ee4e 100644
--- a/pkgs/by-name/cl/clockify/package.nix
+++ b/pkgs/by-name/cl/clockify/package.nix
@@ -22,13 +22,13 @@ appimageTools.wrapType2 rec {
       install -Dm 444 ${appimageContents}/clockify.png -t $out/share/pixmaps
 
       substituteInPlace $out/share/applications/clockify.desktop \
-        --replace 'Exec=AppRun' 'Exec=${pname}'
+        --replace-fail 'Exec=AppRun' 'Exec=${pname}'
     '';
 
-  meta = with lib; {
+  meta = {
     description = "Free time tracker and timesheet app that lets you track work hours across projects";
     homepage = "https://clockify.me";
-    license = licenses.unfree;
+    license = lib.licenses.unfree;
     maintainers = [ ];
     mainProgram = "clockify";
     platforms = [ "x86_64-linux" ];
