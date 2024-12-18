From: "Beardhatcode" <git@beardhatcode.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] nextcloud30Packages.apps.recognize: simplify tar extractions
Date: Wed, 18 Dec 2024 18:07:42 +0000
Message-ID: <366241.patch.77ef61daa2eb@nixpkgs.nixlore.dev>
In-Reply-To: <366241@nixpkgs.nixlore.dev>
References: <366241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366241/commits/77ef61daa2ebd37185b263a155fcc39d919aeea0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 20ddea255e64b64d4cba444f41eed48b10370a06)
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
