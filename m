From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] webdav: 5.4.0 -> 5.4.1
Date: Sun, 13 Oct 2024 23:32:27 +0000
Message-ID: <348380.patch.0e349d6abd74@nixpkgs.nixlore.dev>
In-Reply-To: <348380@nixpkgs.nixlore.dev>
References: <348380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348380/commits/0e349d6abd74c2c66b4e4034a506da8c10ae1a80
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hacdias/webdav/compare/v5.4.0...v5.4.1
---
 pkgs/servers/webdav/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/webdav/default.nix b/pkgs/servers/webdav/default.nix
index 44cbe1e1d62e..328345779ff9 100644
--- a/pkgs/servers/webdav/default.nix
+++ b/pkgs/servers/webdav/default.nix
@@ -2,17 +2,19 @@
 
 buildGo123Module rec {
   pname = "webdav";
-  version = "5.4.0";
+  version = "5.4.1";
 
   src = fetchFromGitHub {
     owner = "hacdias";
     repo = "webdav";
     rev = "v${version}";
-    sha256 = "sha256-fZhzU2Buy/MScJNZeq/bMU5WhYCVVMaOF63SODe/+sQ=";
+    sha256 = "sha256-Sm8xnQ6f4Xi4mGTf1rL65wXub6u1zQtCqUjc2caKwpE=";
   };
 
   vendorHash = "sha256-d8WauJ1i429dr79iHgrbFRZCmx+W6OobSINy8aNGG6w=";
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "Simple WebDAV server";
     homepage = "https://github.com/hacdias/webdav";
