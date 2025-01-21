From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xe: modernize
Date: Tue, 21 Jan 2025 15:19:24 +0000
Message-ID: <375560.patch.8f91cddf511e@nixpkgs.nixlore.dev>
In-Reply-To: <375560@nixpkgs.nixlore.dev>
References: <375560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375560/commits/8f91cddf511eb25370738bfbf6a7e2b48084f267
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xe/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/xe/xe/package.nix b/pkgs/by-name/xe/xe/package.nix
index fc17f5411a7c..a7cc1837290f 100644
--- a/pkgs/by-name/xe/xe/package.nix
+++ b/pkgs/by-name/xe/xe/package.nix
@@ -9,19 +9,19 @@ stdenv.mkDerivation rec {
   version = "1.0";
 
   src = fetchFromGitHub {
-    owner = "chneukirchen";
+    owner = "leahneukirchen";
     repo = "xe";
-    rev = "v${version}";
+    tag = "v${version}";
     sha256 = "sha256-yek6flBhgjSeN3M695BglUfcbnUGp3skzWT2W/BxW8Y=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
 
-  meta = with lib; {
+  meta = {
     description = "Simple xargs and apply replacement";
-    homepage = "https://github.com/chneukirchen/xe";
-    license = licenses.publicDomain;
-    platforms = platforms.all;
+    homepage = "https://github.com/leahneukirchen/xe";
+    license = lib.licenses.publicDomain;
+    platforms = lib.platforms.all;
     maintainers = [ ];
     mainProgram = "xe";
   };
