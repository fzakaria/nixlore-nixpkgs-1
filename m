From: "Enrico Tassi" <Enrico.Tassi@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages.hierarchy-builder: do not pass VFILES if version >= 1.1.0 (#341171)
Date: Wed, 25 Sep 2024 11:18:06 +0000
Message-ID: <344418.patch.bbc816baaacc@nixpkgs.nixlore.dev>
In-Reply-To: <344418@nixpkgs.nixlore.dev>
References: <344418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344418/commits/bbc816baaacc90896d2f357966df605b87d69f8d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pierre Roux <pierre.roux@onera.fr>
(cherry picked from commit bbf4cf5e77307117d206b58c19281e6195982697)
---
 .../development/coq-modules/hierarchy-builder/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
index d229f89875b4..571717ce9824 100644
--- a/pkgs/development/coq-modules/hierarchy-builder/default.nix
+++ b/pkgs/development/coq-modules/hierarchy-builder/default.nix
@@ -29,8 +29,6 @@ let hb = mkCoqDerivation {
 
   mlPlugin = true;
 
-  extraInstallFlags = [ "VFILES=structures.v" ];
-
   meta = with lib; {
     description = "High level commands to declare a hierarchy based on packed classes";
     maintainers = with maintainers; [ cohencyril siraben ];
@@ -41,6 +39,8 @@ hb.overrideAttrs (o:
   lib.optionalAttrs (lib.versions.isGe "1.2.0" o.version || o.version == "dev")
     { buildPhase = "make build"; }
   //
-  lib.optionalAttrs (lib.versions.isGe "1.1.0" o.version || o.version == "dev")
-  { installFlags = [ "DESTDIR=$(out)" ] ++ o.installFlags; }
+  (if lib.versions.isGe "1.1.0" o.version || o.version == "dev" then
+   { installFlags = [ "DESTDIR=$(out)" ] ++ o.installFlags; }
+   else
+   { installFlags = [ "VFILES=structures.v" ] ++ o.installFlags; })
 )
