From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coder: migrate to prefetch-yarn-deps
Date: Wed, 22 Nov 2023 22:08:46 +0000
Message-ID: <269303.patch.2617dea3a7fb@nixpkgs.nixlore.dev>
In-Reply-To: <269303@nixpkgs.nixlore.dev>
References: <269303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269303/commits/2617dea3a7fb1a9c046e04a9b925836ae82c6174
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/coder/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
index e00fd43b3a24..f141c286a4d8 100644
--- a/pkgs/development/tools/coder/default.nix
+++ b/pkgs/development/tools/coder/default.nix
@@ -4,7 +4,7 @@
 , makeWrapper
 , buildGoModule
 , fetchYarnDeps
-, fixup_yarn_lock
+, prefetch-yarn-deps
 , pkg-config
 , nodejs
 , yarn
@@ -46,7 +46,7 @@ buildGoModule rec {
 
     pushd site
     yarn config --offline set yarn-offline-mirror ${offlineCache}
-    fixup_yarn_lock yarn.lock
+    fixup-yarn-lock yarn.lock
 
     # node-gyp tries to download always the headers and fails: https://github.com/NixOS/nixpkgs/issues/195404
     # playwright tries to download Chrome and fails
@@ -59,7 +59,7 @@ buildGoModule rec {
   '';
 
   nativeBuildInputs = [
-    fixup_yarn_lock
+    prefetch-yarn-deps
     installShellFiles
     makeWrapper
     nodePackages.node-pre-gyp
