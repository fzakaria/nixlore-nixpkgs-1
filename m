From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] nextcloud30Packages.apps.recognize: simplify tar extractions
Date: Fri, 09 Aug 2024 22:18:01 +0000
Message-ID: <333545.patch.20ddea255e64@nixpkgs.nixlore.dev>
In-Reply-To: <333545@nixpkgs.nixlore.dev>
References: <333545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333545/commits/20ddea255e64b64d4cba444f41eed48b10370a06
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/packages/apps/recognize.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/nextcloud/packages/apps/recognize.nix b/pkgs/servers/nextcloud/packages/apps/recognize.nix
index 80a3293c3b86..6ce6c994bf9b 100644
--- a/pkgs/servers/nextcloud/packages/apps/recognize.nix
+++ b/pkgs/servers/nextcloud/packages/apps/recognize.nix
@@ -34,13 +34,10 @@ stdenv.mkDerivation rec {
   unpackPhase = ''
     # Merge the app and the models from github
     tar -xzpf "${builtins.elemAt srcs 0}" recognize;
-    tar -xzpf "${builtins.elemAt srcs 1}" recognize-${version}/models;
-    mv recognize-${version}/models recognize
+    tar -xzpf "${builtins.elemAt srcs 1}" -C recognize --strip-components=1 recognize-${version}/models
 
     # Place the tensorflow lib at the right place for building
-    cd recognize/node_modules/@tensorflow/tfjs-node/deps
-    tar -xzpf "${builtins.elemAt srcs 2}"
-    cd -
+    tar -xzpf "${builtins.elemAt srcs 2}" -C recognize/node_modules/@tensorflow/tfjs-node/deps
   '';
 
   patchPhase = ''
