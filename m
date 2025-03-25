From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fetchhg: add `unpacked` to passthru to match `fetchurl`
Date: Tue, 25 Mar 2025 01:45:58 +0000
Message-ID: <392938.patch.32c2cc40a78d@nixpkgs.nixlore.dev>
In-Reply-To: <392938@nixpkgs.nixlore.dev>
References: <392938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392938/commits/32c2cc40a78dc386ce012876096465255e9183d3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchhg/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchhg/default.nix b/pkgs/build-support/fetchhg/default.nix
index dd6a8cfa87be..5a1da77d3b4c 100644
--- a/pkgs/build-support/fetchhg/default.nix
+++ b/pkgs/build-support/fetchhg/default.nix
@@ -17,7 +17,7 @@ if hash != null && sha256 != null then
   throw "Only one of sha256 or hash can be set"
 else
   # TODO: statically check if mercurial as the https support if the url starts with https.
-  stdenvNoCC.mkDerivation {
+  stdenvNoCC.mkDerivation (finalAttrs: {
     name = "hg-archive" + (lib.optionalString (name != null) "-${name}");
     builder = ./builder.sh;
     nativeBuildInputs = [ mercurial ];
@@ -38,4 +38,10 @@ else
 
     inherit url rev;
     inherit preferLocalBuild;
-  }
+
+    passthru = {
+      unpacked = lib.removeAttrs finalAttrs.finalPackage [ "unpacked" ] // {
+        passthru = removeAttrs finalAttrs.finalPackage.passthru [ "unpacked" ];
+      };
+    };
+  })
