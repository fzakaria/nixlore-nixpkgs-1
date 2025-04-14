From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.blockbuster: fix test in darwin sandbox
Date: Mon, 14 Apr 2025 21:54:03 +0000
Message-ID: <398691.patch.d8a6381af7d8@nixpkgs.nixlore.dev>
In-Reply-To: <398691@nixpkgs.nixlore.dev>
References: <398691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398691/commits/d8a6381af7d8f4069df27c32f149be2d1e8fc96c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blockbuster/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/blockbuster/default.nix b/pkgs/development/python-modules/blockbuster/default.nix
index 2fee3087da58..0560a02915a6 100644
--- a/pkgs/development/python-modules/blockbuster/default.nix
+++ b/pkgs/development/python-modules/blockbuster/default.nix
@@ -36,6 +36,8 @@ buildPythonPackage rec {
     "test_ssl_socket"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "blockbuster" ];
 
   meta = {
