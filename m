From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] openvscode-server: fix node-pty rebuild
Date: Thu, 20 Feb 2025 13:08:43 +0000
Message-ID: <383648.patch.c9387e4bfa60@nixpkgs.nixlore.dev>
In-Reply-To: <383648@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648/commits/c9387e4bfa60ac6422887262938955f497fdaef1
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/openvscode-server/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
index b49884b77212..4d5b04f3b28e 100644
--- a/pkgs/servers/openvscode-server/default.nix
+++ b/pkgs/servers/openvscode-server/default.nix
@@ -165,6 +165,11 @@ stdenv.mkDerivation (finalAttrs: {
       echo 11 > $HOME/.node-gyp/${nodejs.version}/installVersion
       ln -sfv ${nodejs}/include $HOME/.node-gyp/${nodejs.version}
     ''
+    ## node-pty build fix
+    + ''
+      substituteInPlace remote/node_modules/node-pty/scripts/post-install.js \
+        --replace-fail "npx node-gyp" "$npm_config_node_gyp"
+    ''
     ## rebuild native binaries
     + ''
       echo >&2 "Rebuilding from source in ./remote"
