From: "Egor Savkin" <es@m-labs.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix non-existent `node_modules` path
Date: Mon, 13 May 2024 08:16:43 +0000
Message-ID: <311289.patch.bc687ff34ade@nixpkgs.nixlore.dev>
In-Reply-To: <311289@nixpkgs.nixlore.dev>
References: <311289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311289/commits/bc687ff34ade66fd4a80533794247fee09b63f50
X-GitHub-Login: thomasfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Egor Savkin <es@m-labs.hk>
---
 pkgs/servers/web-apps/hedgedoc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
index c347aacea46a..6a9d2219cf1b 100644
--- a/pkgs/servers/web-apps/hedgedoc/default.nix
+++ b/pkgs/servers/web-apps/hedgedoc/default.nix
@@ -90,12 +90,12 @@ in stdenv.mkDerivation {
     for bin in $out/bin/*; do
       wrapProgram $bin \
         --set NODE_ENV production \
-        --set NODE_PATH "$out/lib/node_modules"
+        --set NODE_PATH "$out/node_modules"
     done
     makeWrapper ${nodejs}/bin/node $out/bin/hedgedoc \
       --add-flags $out/app.js \
       --set NODE_ENV production \
-      --set NODE_PATH "$out/lib/node_modules"
+      --set NODE_PATH "$out/node_modules"
 
     runHook postInstall
   '';
