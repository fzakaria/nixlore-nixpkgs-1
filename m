From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetch-yarn-deps: fix missing cert when fetching packages
Date: Wed, 08 Nov 2023 16:38:07 +0000
Message-ID: <266296.patch.f16843cb3132@nixpkgs.nixlore.dev>
In-Reply-To: <266296@nixpkgs.nixlore.dev>
References: <266296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266296/commits/f16843cb3132944db30896992d319a693fa050c6
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found while updating element-web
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
