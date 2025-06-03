From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openscad-unstable: disable failing tests due to manifold update
Date: Tue, 03 Jun 2025 14:37:45 +0000
Message-ID: <413621.patch.611aadab19e9@nixpkgs.nixlore.dev>
In-Reply-To: <413621@nixpkgs.nixlore.dev>
References: <413621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413621/commits/611aadab19e921f3ca71e6d2a363f74bc0b21851
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscad-unstable/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index 280f4035a5ce..2e357632851a 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -150,7 +150,8 @@ clangStdenv.mkDerivation rec {
   checkFlags = [
     "-E"
     # some fontconfig issues cause pdf output to have wrong font
-    "pdfexporttest"
+    # manifold update caused slight rendering changes
+    "pdfexporttest|amfrendermanifoldtest_(issue1105|bad-stl-pcbvicebar|bad-stl-tardis)"
   ];
 
   meta = with lib; {
