From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.great-tables: allow local networking on darwin to fix a failing test
Date: Sat, 14 Sep 2024 16:17:24 +0000
Message-ID: <341873.patch.bf9554b13294@nixpkgs.nixlore.dev>
In-Reply-To: <341873@nixpkgs.nixlore.dev>
References: <341873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341873/commits/bf9554b13294491be45df3c886cf744c2a68ce24
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/great-tables/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/great-tables/default.nix b/pkgs/development/python-modules/great-tables/default.nix
index a16f0328b3ba..6283a429f8b3 100644
--- a/pkgs/development/python-modules/great-tables/default.nix
+++ b/pkgs/development/python-modules/great-tables/default.nix
@@ -79,6 +79,8 @@ buildPythonPackage rec {
     "test_save_non_png"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Library for rendering and formatting dataframes";
     homepage = "https://github.com/posit-dev/great-tables";
