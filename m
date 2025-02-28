From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.subliminal: set setuptools as build system
Date: Fri, 28 Feb 2025 12:35:36 +0000
Message-ID: <385786.patch.9151cdb81ea0@nixpkgs.nixlore.dev>
In-Reply-To: <385786@nixpkgs.nixlore.dev>
References: <385786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385786/commits/9151cdb81ea0f663388a62775677c8cdba4c7c20
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/subliminal/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/subliminal/default.nix b/pkgs/development/python-modules/subliminal/default.nix
index 1bee4c4ab691..9c97b8a8861d 100644
--- a/pkgs/development/python-modules/subliminal/default.nix
+++ b/pkgs/development/python-modules/subliminal/default.nix
@@ -17,6 +17,7 @@
   rarfile,
   requests,
   platformdirs,
+  setuptools,
   stevedore,
   tomli,
 
@@ -42,6 +43,8 @@ buildPythonPackage rec {
     hash = "sha256-g7gg2qdLKl7bg/nNXRWN9wZaNShOOc38sVASZrIycMU=";
   };
 
+  build-system = [ setuptools ];
+
   propagatedBuildInputs = [
     babelfish
     beautifulsoup4
