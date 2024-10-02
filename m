From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bencodetools: fix build
Date: Wed, 02 Oct 2024 06:16:14 +0000
Message-ID: <345860.patch.e94875c7974a@nixpkgs.nixlore.dev>
In-Reply-To: <345860@nixpkgs.nixlore.dev>
References: <345860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345860/commits/e94875c7974a819e5f7dcaa2d3b0f025552c5b66
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OPNA2608 <opna2608@protonmail.com>
---
 pkgs/development/libraries/bencodetools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/bencodetools/default.nix b/pkgs/development/libraries/bencodetools/default.nix
index 0a9694367340..02b0fe080f41 100644
--- a/pkgs/development/libraries/bencodetools/default.nix
+++ b/pkgs/development/libraries/bencodetools/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
-    python3
+    (python3.withPackages (ps: with ps; [ distutils ]))
   ];
 
   # installCheck instead of check due to -install_name'd library on Darwin
