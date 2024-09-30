From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatd: fix darwin build
Date: Mon, 30 Sep 2024 17:02:52 +0000
Message-ID: <345548.patch.6217cafa30f6@nixpkgs.nixlore.dev>
In-Reply-To: <345548@nixpkgs.nixlore.dev>
References: <345548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345548/commits/6217cafa30f6616e902f1fe730db1834f0624a99
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chatd/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chatd/package.nix b/pkgs/by-name/ch/chatd/package.nix
index ad8a222ac89a..59e36a2f298c 100644
--- a/pkgs/by-name/ch/chatd/package.nix
+++ b/pkgs/by-name/ch/chatd/package.nix
@@ -33,9 +33,8 @@ buildNpmPackage rec {
   nativeBuildInputs = [
     makeWrapper
     electron
-    autoPatchelfHook # for onnx libs
     pkg-config
-  ];
+  ] ++ lib.optional stdenv.isLinux autoPatchelfHook; # for onnx libs
 
   buildInputs = [
     stdenv.cc.cc.lib # for libstdc++.so, required by onnxruntime
