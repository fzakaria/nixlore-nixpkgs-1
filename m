From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jsoncons: 0.176.0 -> 1.1.0
Date: Sat, 17 Aug 2024 05:34:58 +0000
Message-ID: <335293.patch.94f9d8b7c22a@nixpkgs.nixlore.dev>
In-Reply-To: <335293@nixpkgs.nixlore.dev>
References: <335293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335293/commits/94f9d8b7c22a97b616db1ca7d554d7436ca76213
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsoncons/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/js/jsoncons/package.nix b/pkgs/by-name/js/jsoncons/package.nix
index cc39e4c895c6..03ac7a6163f6 100644
--- a/pkgs/by-name/js/jsoncons/package.nix
+++ b/pkgs/by-name/js/jsoncons/package.nix
@@ -2,23 +2,25 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jsoncons";
-  version = "0.176.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "danielaparker";
     repo = "jsoncons";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-RDF5HL6utM/6wna1TxCefl7X8B1qp6nsEDrguTLrtgA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3NG9Jal3+BdcFeWAIq3eFoV+1ywUCsWafe/WNu2VJU8=";
   };
 
   nativeBuildInputs = [ cmake ];
 
-  meta = with lib; {
+  env.NIX_CFLAGS_COMPILE = "-std=c++20 -Wno-error";
+
+  meta = {
     description = "C++, header-only library for constructing JSON and JSON-like data formats";
     homepage = "https://danielaparker.github.io/jsoncons/";
-    changelog = "https://github.com/danielaparker/jsoncons/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = licenses.boost;
-    maintainers = with maintainers; [ sikmir ];
-    platforms = platforms.all;
+    changelog = "https://github.com/danielaparker/jsoncons/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.boost;
+    maintainers = with lib.maintainers; [ sikmir ];
+    platforms = lib.platforms.all;
   };
 })
