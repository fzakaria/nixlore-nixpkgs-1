From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wyoming-piper: 1.5.2 -> 1.5.4
Date: Thu, 15 May 2025 00:32:51 +0000
Message-ID: <407209.patch.d6c0bbeff857@nixpkgs.nixlore.dev>
In-Reply-To: <407209@nixpkgs.nixlore.dev>
References: <407209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407209/commits/d6c0bbeff8575884c59ebb8648039de2bbe23489
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rhasspy/wyoming-piper/blob/v1.5.4/CHANGELOG.md
---
 pkgs/by-name/wy/wyoming-piper/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wy/wyoming-piper/package.nix b/pkgs/by-name/wy/wyoming-piper/package.nix
index 37118de9d98b..7913ae7034dd 100644
--- a/pkgs/by-name/wy/wyoming-piper/package.nix
+++ b/pkgs/by-name/wy/wyoming-piper/package.nix
@@ -6,16 +6,22 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "wyoming-piper";
-  version = "1.5.2";
+  version = "1.5.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = "wyoming-piper";
     tag = "v${version}";
-    hash = "sha256-HxLs2NH5muYzVfOtfLlV09BQ3waIfZKBCTiK/Tha6r4=";
+    hash = "sha256-twDavqMGtThSsaFA/PR3h3ivEuZIO5dZaKtwu0XHg/o=";
   };
 
+  postPatch = ''
+    # https://github.com/rhasspy/wyoming-piper/issues/23
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "1.5.3"' 'version = "${version}"'
+  '';
+
   build-system = with python3Packages; [
     setuptools
   ];
