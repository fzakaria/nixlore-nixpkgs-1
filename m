From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stubby: fix eval by removing darwin.Security
Date: Wed, 07 May 2025 16:59:00 +0000
Message-ID: <404978.patch.bed71f2713d9@nixpkgs.nixlore.dev>
In-Reply-To: <404978@nixpkgs.nixlore.dev>
References: <404978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404978/commits/bed71f2713d935e2d07ae1759d01e2ece7b5cddc
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

according to the eval warning this was removed and now is a noop
---
 pkgs/by-name/st/stubby/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/st/stubby/package.nix b/pkgs/by-name/st/stubby/package.nix
index 42aab6d58a49..585edede4df9 100644
--- a/pkgs/by-name/st/stubby/package.nix
+++ b/pkgs/by-name/st/stubby/package.nix
@@ -5,7 +5,6 @@
   lib,
   stdenv,
   cmake,
-  darwin,
   getdns,
   libyaml,
   openssl,
@@ -31,14 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
     yq
   ];
 
-  buildInputs =
-    [
-      getdns
-      libyaml
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ systemd ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.Security ];
+  buildInputs = [
+    getdns
+    libyaml
+    openssl
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [ systemd ];
 
   postInstall = ''
     rm -r $out/share/doc
