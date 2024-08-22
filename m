From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] kanidm: 1.3.2 -> 1.3.3
Date: Thu, 22 Aug 2024 12:16:14 +0000
Message-ID: <336528.patch.f10dac3c89a3@nixpkgs.nixlore.dev>
In-Reply-To: <336528@nixpkgs.nixlore.dev>
References: <336528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336528/commits/f10dac3c89a311343f41b42c917e562e382e68fc
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e78f80bc6bd9123a25d4eb2da33a816425d49712)
---
 pkgs/by-name/ka/kanidm/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ka/kanidm/package.nix b/pkgs/by-name/ka/kanidm/package.nix
index 55130c470834..1f845756304f 100644
--- a/pkgs/by-name/ka/kanidm/package.nix
+++ b/pkgs/by-name/ka/kanidm/package.nix
@@ -20,16 +20,16 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "kanidm";
-  version = "1.3.2";
+  version = "1.3.3";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-YFmWZlDcsSk+7EGkoK0SkAhNsrIQa55IRIVqisX3zqE=";
+    hash = "sha256-W5G7osV4du6w/BfyY9YrDzorcLNizRsoz70RMfO2AbY=";
   };
 
-  cargoHash = "sha256-8ZENe576gqm+FkQPCgz6mScqdacHilARFWmfe+kDL2A=";
+  cargoHash = "sha256-gJrzOK6vPPBgsQFkKrbMql00XSfKGjgpZhYJLTURxoI=";
 
   KANIDM_BUILD_PROFILE = "release_nixos_${arch}";
 
@@ -89,7 +89,7 @@ rustPlatform.buildRustPackage rec {
       inherit (nixosTests) kanidm;
     };
 
-    updateScript = nix-update-script { 
+    updateScript = nix-update-script {
       # avoid spurious releases and tags such as "debs"
       extraArgs = [
         "-vr"
