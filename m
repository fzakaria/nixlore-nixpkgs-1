From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] root: propagate nlohmann_json
Date: Wed, 18 Dec 2024 22:31:37 +0000
Message-ID: <366357.patch.3b307f77be6f@nixpkgs.nixlore.dev>
In-Reply-To: <366357@nixpkgs.nixlore.dev>
References: <366357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366357/commits/3b307f77be6f84cc0189c4e478eab18d66f8a920
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/root/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
index 110c780497ad..039fe1b11635 100644
--- a/pkgs/by-name/ro/root/package.nix
+++ b/pkgs/by-name/ro/root/package.nix
@@ -81,6 +81,9 @@ stdenv.mkDerivation rec {
     pkg-config
     git
   ];
+  propagatedBuildInputs = [
+    nlohmann_json # link interface of target "ROOT::ROOTEve"
+  ];
   buildInputs =
     [
       davix
@@ -98,7 +101,6 @@ stdenv.mkDerivation rec {
       libxml2
       llvm_18
       lz4
-      nlohmann_json
       openblas
       openssl
       patchRcPathCsh
