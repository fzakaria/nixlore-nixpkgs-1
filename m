From: "Jon Gjengset" <jon@thesquareplanet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] faiss: unbreak pythonless build
Date: Mon, 19 Aug 2024 13:32:58 +0000
Message-ID: <335815.patch.dac849b163f2@nixpkgs.nixlore.dev>
In-Reply-To: <335815@nixpkgs.nixlore.dev>
References: <335815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335815/commits/dac849b163f22f5d1fe6587fb5fd5e9f36562648
X-GitHub-Login: jonhoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `pythonSupport = false`, `dist` won't exist.
---
 pkgs/development/libraries/science/math/faiss/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index 9d0dea3ff6a1..5d432caffa24 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -46,11 +46,7 @@ in
 stdenv.mkDerivation {
   inherit pname version;
 
-  outputs = [
-    "out"
-    "demos"
-    "dist"
-  ];
+  outputs = [ "out" "demos" ] ++ lib.optionals pythonSupport [ "dist" ];
 
   src = fetchFromGitHub {
     owner = "facebookresearch";
