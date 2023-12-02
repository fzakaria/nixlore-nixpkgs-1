From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetch-yarn-deps: fix missing cert when fetching packages
Date: Sat, 02 Dec 2023 11:30:14 +0000
Message-ID: <271637.patch.d9c4a3c561dd@nixpkgs.nixlore.dev>
In-Reply-To: <271637@nixpkgs.nixlore.dev>
References: <271637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271637/commits/d9c4a3c561ddf64cbca54c5091ecb29ecd3915de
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
index 06c82c8d8e2b..e837f7457d17 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -64,6 +64,7 @@ in {
 
       nativeBuildInputs = [ prefetch-yarn-deps cacert ];
       GIT_SSL_CAINFO = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+      NODE_EXTRA_CA_CERTS = "${cacert}/etc/ssl/certs/ca-bundle.crt";
 
       buildPhase = ''
         runHook preBuild
