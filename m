From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pgmodeler: fix macOS Application generation
Date: Thu, 04 Apr 2024 11:07:13 +0000
Message-ID: <301513.patch.7a5d27bf1dd4@nixpkgs.nixlore.dev>
In-Reply-To: <301513@nixpkgs.nixlore.dev>
References: <301513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301513/commits/7a5d27bf1dd4019cf46e535df6d93f30401c7a58
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/applications/misc/pgmodeler/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/applications/misc/pgmodeler/default.nix b/pkgs/applications/misc/pgmodeler/default.nix
index 9f16ed09941e..ae9e9d87c207 100644
--- a/pkgs/applications/misc/pgmodeler/default.nix
+++ b/pkgs/applications/misc/pgmodeler/default.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
     "PGSQL_LIB=${postgresql.lib}/lib/libpq.dylib"
     "XML_INC=${libxml2.dev}/include/libxml2"
     "XML_LIB=${libxml2.out}/lib/libxml2.dylib"
+    "PREFIX=${placeholder "out"}/Applications/pgModeler.app/Contents"
   ];
 
   # todo: libpq would suffice here. Unfortunately this won't work, if one uses only postgresql.lib here.
@@ -35,6 +36,16 @@ stdenv.mkDerivation rec {
     ++ lib.optionals stdenv.isLinux [ qtwayland ]
     ++ lib.optionals stdenv.isDarwin [ cups libxml2 ];
 
+  postInstall = lib.optionalString stdenv.isDarwin ''
+    mkdir -p $out/bin
+    for item in pgmodeler pgmodeler-{cli,se,ch}
+    do
+      ln -s $out/Applications/pgModeler.app/Contents/MacOS/$item $out/bin
+    done
+  '';
+
+  dontWrapQtApps = lib.optional stdenv.isDarwin true;
+
   meta = with lib; {
     description = "A database modeling tool for PostgreSQL";
     homepage = "https://pgmodeler.io/";
