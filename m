From: "Egor Savkin" <es@m-labs.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix scripts not being able to find bash and node
Date: Mon, 13 May 2024 08:16:44 +0000
Message-ID: <311289.patch.26d63b53b5d5@nixpkgs.nixlore.dev>
In-Reply-To: <311289@nixpkgs.nixlore.dev>
References: <311289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311289/commits/26d63b53b5d53be566f79dc23aced8cadc22899f
X-GitHub-Login: thomasfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Egor Savkin <es@m-labs.hk>
---
 pkgs/servers/web-apps/hedgedoc/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/hedgedoc/default.nix b/pkgs/servers/web-apps/hedgedoc/default.nix
index 6a9d2219cf1b..68e9e345b3c4 100644
--- a/pkgs/servers/web-apps/hedgedoc/default.nix
+++ b/pkgs/servers/web-apps/hedgedoc/default.nix
@@ -6,6 +6,7 @@
 , yarn
 , makeBinaryWrapper
 , nodejs
+, bash
 , python3
 , nixosTests
 }:
@@ -90,7 +91,8 @@ in stdenv.mkDerivation {
     for bin in $out/bin/*; do
       wrapProgram $bin \
         --set NODE_ENV production \
-        --set NODE_PATH "$out/node_modules"
+        --set NODE_PATH "$out/node_modules" \
+        --set PATH "$PATH:${nodejs}/bin:${bash}/bin"
     done
     makeWrapper ${nodejs}/bin/node $out/bin/hedgedoc \
       --add-flags $out/app.js \
