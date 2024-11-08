From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cx-freeze: unbreak
Date: Fri, 08 Nov 2024 11:45:22 +0000
Message-ID: <354460.patch.7b094e2b2b6b@nixpkgs.nixlore.dev>
In-Reply-To: <354460@nixpkgs.nixlore.dev>
References: <354460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354460/commits/7b094e2b2b6b3a06d05117d74f8b17a4c820c1d7
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cx-freeze/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cx-freeze/default.nix b/pkgs/development/python-modules/cx-freeze/default.nix
index 00b0eee17544..ea2d9d1b0ca6 100644
--- a/pkgs/development/python-modules/cx-freeze/default.nix
+++ b/pkgs/development/python-modules/cx-freeze/default.nix
@@ -29,8 +29,7 @@ buildPythonPackage rec {
     sed -i /patchelf/d pyproject.toml
     # Build system requirements
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools>=65.6.3,<71" "setuptools" \
-      --replace-fail "wheel>=0.42.0,<=0.43.0" "wheel"
+      --replace-fail "setuptools>=70.1,<75" "setuptools"
   '';
 
   build-system = [
