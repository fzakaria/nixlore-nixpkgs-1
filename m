From: "Enrico Tassi" <Enrico.Tassi@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] do not pass VFILES if version >= 1.1.0
Date: Wed, 11 Sep 2024 09:54:59 +0000
Message-ID: <341171.patch.8b446f5cfb0c@nixpkgs.nixlore.dev>
In-Reply-To: <341171@nixpkgs.nixlore.dev>
References: <341171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341171/commits/8b446f5cfb0c1c18ff998ba255cf65d894d9ea6a
X-GitHub-Login: gares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/hierarchy-builder/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
index aee4d65b7cfa..65b910c5491d 100644
--- a/pkgs/development/coq-modules/hierarchy-builder/default.nix
+++ b/pkgs/development/coq-modules/hierarchy-builder/default.nix
@@ -29,8 +29,6 @@ let hb = mkCoqDerivation {
 
   mlPlugin = true;
 
-  extraInstallFlags = [ "VFILES=structures.v" ];
-
   meta = with lib; {
     description = "High level commands to declare a hierarchy based on packed classes";
     maintainers = with maintainers; [ cohencyril siraben ];
@@ -43,4 +41,7 @@ hb.overrideAttrs (o:
   //
   lib.optionalAttrs (lib.versions.isGe "1.1.0" o.version || o.version == "dev")
   { installFlags = [ "DESTDIR=$(out)" ] ++ o.installFlags; }
+  //
+  lib.optionalAttrs (lib.versions.isLt "1.1.0" o.version)
+  { installFlags = [ "VFILES=structures.v" ] ++ o.installFlags; }
 )
