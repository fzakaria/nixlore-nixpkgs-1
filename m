From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] scipy: omit xsimd on platforms it does not support
Date: Sun, 07 Jan 2024 23:37:48 +0000
Message-ID: <279475.patch.075ea0a49bc5@nixpkgs.nixlore.dev>
In-Reply-To: <279475@nixpkgs.nixlore.dev>
References: <279475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279475/commits/075ea0a49bc596bdca850718da9c2e321483832e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scipy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
index 2c5ecd42585c..3a4499dd4905 100644
--- a/pkgs/development/python-modules/scipy/default.nix
+++ b/pkgs/development/python-modules/scipy/default.nix
@@ -99,6 +99,7 @@ in buildPythonPackage {
     lapack
     pybind11
     pooch
+  ] ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform xsimd) [
     xsimd
   ] ++ lib.optionals (pythonOlder "3.9") [
     libxcrypt
