From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] brlaser: Switch to maintained fork
Date: Sun, 09 Feb 2025 10:30:26 +0000
Message-ID: <380593.patch.cc1265d99558@nixpkgs.nixlore.dev>
In-Reply-To: <380593@nixpkgs.nixlore.dev>
References: <380593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380593/commits/cc1265d99558e02ab13a26372c38dd2b56baf924
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brlaser/package.nix | 45 +++++------------------------
 1 file changed, 8 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/br/brlaser/package.nix b/pkgs/by-name/br/brlaser/package.nix
index deeda18924ec..b7d5e8cf4488 100644
--- a/pkgs/by-name/br/brlaser/package.nix
+++ b/pkgs/by-name/br/brlaser/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "brlaser";
-  version = "6-unstable-2023-02-30";
+  version = "6.2.7";
 
   src = fetchFromGitHub {
-    owner = "pdewacht";
+    owner = "Owl-Maintain";
     repo = "brlaser";
-    rev = "2a49e3287c70c254e7e3ac9dabe9d6a07218c3fa";
-    sha256 = "sha256-1fvO9F7ifbYQHAy54mOx052XutfKXSK6iT/zj4Mhbww=";
+    tag = "v${version}";
+    hash = "sha256-a+TjLmjqBz0b7v6kW1uxh4BGzrYOQ8aMdVo4orZeMT4=";
   };
 
   nativeBuildInputs = [
@@ -38,40 +38,11 @@ stdenv.mkDerivation rec {
     longDescription = ''
       Although most Brother printers support a standard printer language such as PCL or PostScript, not all do. If you have a monochrome Brother laser printer (or multi-function device) and the other open source drivers don't work, this one might help.
 
-      This driver is known to work with these printers:
-
-          Brother DCP-1510
-          Brother DCP-1602
-          Brother DCP-7030
-          Brother DCP-7040
-          Brother DCP-7055
-          Brother DCP-7055W
-          Brother DCP-7060D
-          Brother DCP-7065DN
-          Brother DCP-7080
-          Brother DCP-L2500D
-          Brother DCP-L2520D
-          Brother DCP-L2540DW
-          Brother HL-1110
-          Brother HL-1200
-          Brother HL-2030
-          Brother HL-2140
-          Brother HL-2220
-          Brother HL-2270DW
-          Brother HL-5030
-          Brother HL-L2300D
-          Brother HL-L2320D
-          Brother HL-L2340D
-          Brother HL-L2360D
-          Brother MFC-1910W
-          Brother MFC-7240
-          Brother MFC-7360N
-          Brother MFC-7365DN
-          Brother MFC-7840W
-          Brother MFC-L2710DW
-          Lenovo M7605D
+      This driver is known to work with many printers in the DCP, HL and MFC series, along with a few others.
+      See the homepage for a full list.
     '';
-    homepage = "https://github.com/pdewacht/brlaser";
+    homepage = "https://github.com/Owl-Maintain/brlaser";
+    changelog = "https://github.com/Owl-Maintain/brlaser/releases/tag/v${version}";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ StijnDW ];
