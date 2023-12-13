From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obconf: add compatibility with libxml2-2.12.x
Date: Wed, 13 Dec 2023 14:26:55 +0000
Message-ID: <273983.patch.98d936fb6844@nixpkgs.nixlore.dev>
In-Reply-To: <273983@nixpkgs.nixlore.dev>
References: <273983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273983/commits/98d936fb684490647740407e2436cdc067167e5d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/obconf/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/X11/obconf/default.nix b/pkgs/tools/X11/obconf/default.nix
index f7c435c8135e..f70ece2696a2 100644
--- a/pkgs/tools/X11/obconf/default.nix
+++ b/pkgs/tools/X11/obconf/default.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace configure.ac --replace 2.0.4 ${version}
+    # Compatibility with libxml2-2.12.x
+    sed -i '37a #include <libxml/xmlsave.h>' src/main.c
   '';
 
   meta = {
