From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.gdcm: fix pname
Date: Thu, 09 Jan 2025 23:10:23 +0000
Message-ID: <372504.patch.f92051f481fe@nixpkgs.nixlore.dev>
In-Reply-To: <372504@nixpkgs.nixlore.dev>
References: <372504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372504/commits/f92051f481fe7a5285318c396ecc0f54130c6739
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdcm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gdcm/default.nix b/pkgs/development/libraries/gdcm/default.nix
index c840950140c3..ba4ffc332e68 100644
--- a/pkgs/development/libraries/gdcm/default.nix
+++ b/pkgs/development/libraries/gdcm/default.nix
@@ -16,7 +16,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "gdcm";
+  pname = if enablePython then "python-gdcm" else "gdcm";
   version = "3.0.24";
 
   src = fetchFromGitHub {
