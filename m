From: "Enrico Tassi" <Enrico.Tassi@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/coq-modules/hierarchy-builder/default.nix
Date: Wed, 11 Sep 2024 09:55:00 +0000
Message-ID: <341171.patch.dc9a7f716dd0@nixpkgs.nixlore.dev>
In-Reply-To: <341171@nixpkgs.nixlore.dev>
References: <341171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341171/commits/dc9a7f716dd0517618ed62b751e15f043c8576af
X-GitHub-Login: gares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pierre Roux <pierre.roux@onera.fr>
---
 .../coq-modules/hierarchy-builder/default.nix            | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/coq-modules/hierarchy-builder/default.nix b/pkgs/development/coq-modules/hierarchy-builder/default.nix
index 65b910c5491d..944ce621a08d 100644
--- a/pkgs/development/coq-modules/hierarchy-builder/default.nix
+++ b/pkgs/development/coq-modules/hierarchy-builder/default.nix
@@ -39,9 +39,8 @@ hb.overrideAttrs (o:
   lib.optionalAttrs (lib.versions.isGe "1.2.0" o.version || o.version == "dev")
     { buildPhase = "make build"; }
   //
-  lib.optionalAttrs (lib.versions.isGe "1.1.0" o.version || o.version == "dev")
-  { installFlags = [ "DESTDIR=$(out)" ] ++ o.installFlags; }
-  //
-  lib.optionalAttrs (lib.versions.isLt "1.1.0" o.version)
-  { installFlags = [ "VFILES=structures.v" ] ++ o.installFlags; }
+  (if lib.versions.isGe "1.1.0" o.version || o.version == "dev" then
+   { installFlags = [ "DESTDIR=$(out)" ] ++ o.installFlags; }
+   else
+   { installFlags = [ "VFILES=structures.v" ] ++ o.installFlags; })
 )
