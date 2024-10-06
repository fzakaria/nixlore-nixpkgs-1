From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.circus: allow local networking to fix darwin tests
Date: Sun, 06 Oct 2024 08:47:44 +0000
Message-ID: <346824.patch.ff1081db9926@nixpkgs.nixlore.dev>
In-Reply-To: <346824@nixpkgs.nixlore.dev>
References: <346824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346824/commits/ff1081db9926414f218b93bf3ebaf637d8cd4c3b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/circus/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/circus/default.nix b/pkgs/development/python-modules/circus/default.nix
index e1d975e5b149..392a056df64f 100644
--- a/pkgs/development/python-modules/circus/default.nix
+++ b/pkgs/development/python-modules/circus/default.nix
@@ -83,6 +83,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "circus" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Process and socket manager";
     homepage = "https://github.com/circus-tent/circus";
