From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fetchzip: Move static list into a higher scope
Date: Tue, 28 Nov 2023 23:59:51 +0000
Message-ID: <270759.patch.d8a58fa9db25@nixpkgs.nixlore.dev>
In-Reply-To: <270759@nixpkgs.nixlore.dev>
References: <270759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270759/commits/d8a58fa9db25a395a488b670bcddf97aa596069b
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchzip/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index 0446851d6409..c6defbf8d9e1 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -7,6 +7,10 @@
 
 { lib, fetchurl, unzip, glibcLocalesUtf8 }:
 
+let
+  handledArgs = [ "stripRoot" "extraPostFetch" "postFetch" "extension" "nativeBuildInputs" ];
+in
+
 { name ? "source"
 , url ? ""
 , urls ? []
@@ -74,4 +78,4 @@ fetchurl ({
     '';
     # ^ Remove non-owner write permissions
     # Fixes https://github.com/NixOS/nixpkgs/issues/38649
-} // removeAttrs args [ "stripRoot" "extraPostFetch" "postFetch" "extension" "nativeBuildInputs" ])
+} // removeAttrs args handledArgs)
