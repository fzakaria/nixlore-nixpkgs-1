From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.qdrant-client: relax `portalocker` dependency
Date: Thu, 06 Feb 2025 12:24:41 +0000
Message-ID: <379820.patch.41ef2e876d37@nixpkgs.nixlore.dev>
In-Reply-To: <379820@nixpkgs.nixlore.dev>
References: <379820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379820/commits/41ef2e876d37c66f68b8665503663945845115ee
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qdrant-client/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/qdrant-client/default.nix b/pkgs/development/python-modules/qdrant-client/default.nix
index 20de8ca53130..f4ec594f2153 100644
--- a/pkgs/development/python-modules/qdrant-client/default.nix
+++ b/pkgs/development/python-modules/qdrant-client/default.nix
@@ -32,6 +32,10 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [
+    "portalocker"
+  ];
+
   dependencies = [
     grpcio
     grpcio-tools
