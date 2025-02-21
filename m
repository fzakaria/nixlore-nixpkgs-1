From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.lancedb: relax pylance dependency
Date: Fri, 21 Feb 2025 13:50:37 +0000
Message-ID: <383941.patch.e32fed4bde13@nixpkgs.nixlore.dev>
In-Reply-To: <383941@nixpkgs.nixlore.dev>
References: <383941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383941/commits/e32fed4bde13e3decac837c4a423b512634b0780
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lancedb/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/lancedb/default.nix b/pkgs/development/python-modules/lancedb/default.nix
index 929fc5843bd1..28dcdb583228 100644
--- a/pkgs/development/python-modules/lancedb/default.nix
+++ b/pkgs/development/python-modules/lancedb/default.nix
@@ -66,6 +66,11 @@ buildPythonPackage rec {
     openssl
   ];
 
+  pythonRelaxDeps = [
+    # pylance is pinned to a specific release
+    "pylance"
+  ];
+
   dependencies = [
     attrs
     cachetools
