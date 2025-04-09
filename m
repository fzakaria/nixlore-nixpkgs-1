From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.xenstore-tool: drop postPatch
Date: Wed, 09 Apr 2025 19:20:17 +0000
Message-ID: <397450.patch.4dce82f7fd66@nixpkgs.nixlore.dev>
In-Reply-To: <397450@nixpkgs.nixlore.dev>
References: <397450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397450/commits/4dce82f7fd665ab95264fdb9c986caa58601f8f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: SigmaSquadron <alpha@sigmasquadron.net>
---
 pkgs/development/ocaml-modules/xenstore-tool/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/xenstore-tool/default.nix b/pkgs/development/ocaml-modules/xenstore-tool/default.nix
index df61ab0eb491..d7c85b729c80 100644
--- a/pkgs/development/ocaml-modules/xenstore-tool/default.nix
+++ b/pkgs/development/ocaml-modules/xenstore-tool/default.nix
@@ -11,10 +11,6 @@ buildDunePackage {
 
   inherit (xenstore_transport) src version;
 
-  postPatch = ''
-    substituteInPlace cli/dune --replace 'libraries ' 'libraries camlp-streams '
-  '';
-
   buildInputs = [
     camlp-streams
     xenstore_transport
