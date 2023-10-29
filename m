From: "Julian Stecklina" <js@alien8.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] lizardfs: use systemdLibs instead of systemdMinial
Date: Sun, 29 Oct 2023 12:15:30 +0000
Message-ID: <264163.patch.5b0b52c895f1@nixpkgs.nixlore.dev>
In-Reply-To: <264163@nixpkgs.nixlore.dev>
References: <264163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264163/commits/5b0b52c895f1c1bb7170a5fdd401995e77fd17c3
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/lizardfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/filesystems/lizardfs/default.nix b/pkgs/tools/filesystems/lizardfs/default.nix
index 7f7a9f54fd82..4233642d5954 100644
--- a/pkgs/tools/filesystems/lizardfs/default.nix
+++ b/pkgs/tools/filesystems/lizardfs/default.nix
@@ -16,7 +16,7 @@
 , judy
 , pam
 , spdlog
-, systemdMinimal
+, systemdLibs
 , zlib # optional
 }:
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     db fuse asciidoc libxml2 libxslt docbook_xml_dtd_412 docbook_xsl
-    zlib boost judy pam spdlog python3 systemdMinimal
+    zlib boost judy pam spdlog python3 systemdLibs
   ];
 
   meta = with lib; {
