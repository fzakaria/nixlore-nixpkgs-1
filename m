From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] howard-hinnant-date: enable for Windows
Date: Tue, 08 Oct 2024 19:25:33 +0000
Message-ID: <347330.patch.babfed05cc9b@nixpkgs.nixlore.dev>
In-Reply-To: <347330@nixpkgs.nixlore.dev>
References: <347330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347330/commits/babfed05cc9bf43ee57b7cfae3d459a1b9e817cd
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/howard-hinnant-date/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/howard-hinnant-date/default.nix b/pkgs/development/libraries/howard-hinnant-date/default.nix
index 953dd472210a..3f7210df56f7 100644
--- a/pkgs/development/libraries/howard-hinnant-date/default.nix
+++ b/pkgs/development/libraries/howard-hinnant-date/default.nix
@@ -61,11 +61,17 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
 
+  # fixes "cycle detected in build"
+  postInstall = lib.optionalString stdenv.hostPlatform.isWindows ''
+    mkdir $dev/lib
+    mv $out/CMake $dev/lib/cmake
+  '';
+
   meta = with lib; {
     license = licenses.mit;
     description = "Date and time library based on the C++11/14/17 <chrono> header";
     homepage = "https://github.com/HowardHinnant/date";
-    platforms = platforms.unix;
+    platforms = with platforms; unix ++ windows;
     maintainers = with maintainers; [ r-burns ];
   };
 }
