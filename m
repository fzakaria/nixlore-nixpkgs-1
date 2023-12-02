From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetch-yarn-deps: fix missing cert when fetching packages
Date: Sat, 02 Dec 2023 11:30:03 +0000
Message-ID: <271635.patch.f734ede78b9d@nixpkgs.nixlore.dev>
In-Reply-To: <271635@nixpkgs.nixlore.dev>
References: <271635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271635/commits/f734ede78b9dc9c424e6c2e3dc5186b323c0765c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found while updating element-web

(cherry picked from commit f16843cb3132944db30896992d319a693fa050c6)
---
 pkgs/build-support/node/fetch-yarn-deps/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index f3b5a6bd163b..aeb6a4ed2e40 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -60,6 +60,7 @@ in {
 
       nativeBuildInputs = [ prefetch-yarn-deps ];
       GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+      NODE_EXTRA_CA_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
       buildPhase = ''
         runHook preBuild
