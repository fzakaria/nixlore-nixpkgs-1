From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] libpg_query: 16-5.1.0 -> 17-6.0.0
Date: Mon, 16 Dec 2024 19:16:25 +0000
Message-ID: <365668.patch.e32d6c0b5cba@nixpkgs.nixlore.dev>
In-Reply-To: <365668@nixpkgs.nixlore.dev>
References: <365668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365668/commits/e32d6c0b5cba9a49ad7083a9ed9ba5ae8e44cbf3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpg_query/package.nix | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libpg_query/package.nix b/pkgs/by-name/li/libpg_query/package.nix
index 293504c5d9bc..fd39d60da250 100644
--- a/pkgs/by-name/li/libpg_query/package.nix
+++ b/pkgs/by-name/li/libpg_query/package.nix
@@ -4,16 +4,18 @@
   fetchFromGitHub,
   which,
   squawk,
+  protobufc,
+  xxHash,
 }:
 stdenv.mkDerivation rec {
   pname = "libpg_query";
-  version = "16-5.1.0";
+  version = "17-6.0.0";
 
   src = fetchFromGitHub {
     owner = "pganalyze";
     repo = "libpg_query";
-    rev = version;
-    hash = "sha256-X48wjKdgkAc4wUubQ5ip1zZYiCKzQJyQTgGvO/pOY3I=";
+    tag = version;
+    hash = "sha256-hwF3kowuMmc1eXMdvhoCpBxT6++wp29MRYhy4S5Jhfg=";
   };
 
   nativeBuildInputs = [ which ];
@@ -24,9 +26,19 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
-    install -Dm644 -t $out/lib libpg_query.a
-    install -Dm644 -t $out/include pg_query.h
-    install -Dm644 -t $out/lib libpg_query${stdenv.hostPlatform.extensions.sharedLibrary}
+    runHook preInstall
+
+    install -Dm644 libpg_query.a -t $out/lib
+    install -Dm644 libpg_query${stdenv.hostPlatform.extensions.sharedLibrary} -t $out/lib
+    cp -r src/include $out/include
+    cp -r src/postgres/include/* $out/include
+    cp -r protobuf $out/include/protobuf
+    ln -s ${protobufc.dev}/include/protobuf-c $out/include/protobuf-c
+    cp -r ${protobufc.dev}/include/protobuf-c/* $out/include
+    ln -s ${xxHash}/include $out/include/xxhash
+    install -Dm644 pg_query.h -t $out/include
+
+    runHook postInstall
   '';
 
   doCheck = true;
