From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.patool: enable pythonImportsCheck
Date: Wed, 25 Sep 2024 17:33:07 +0000
Message-ID: <344483.patch.a926bb10d106@nixpkgs.nixlore.dev>
In-Reply-To: <344483@nixpkgs.nixlore.dev>
References: <344483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344483/commits/a926bb10d1069dbb7f8162cf878c4302bfa11874
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/patool/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/patool/default.nix b/pkgs/development/python-modules/patool/default.nix
index e60672eb4b6f..b4b812021bd3 100644
--- a/pkgs/development/python-modules/patool/default.nix
+++ b/pkgs/development/python-modules/patool/default.nix
@@ -57,6 +57,8 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  pythonImportsCheck = [ "patoolib" ];
+
   nativeCheckInputs = [ pytestCheckHook ] ++ compression-utilities;
 
   disabledTests = [
