From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.nbmake: disable unreliable tests
Date: Thu, 28 Nov 2024 15:28:36 +0000
Message-ID: <359867.patch.a381a4bfe627@nixpkgs.nixlore.dev>
In-Reply-To: <359867@nixpkgs.nixlore.dev>
References: <359867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359867/commits/a381a4bfe627dce9239b88d37fda102315ce3736
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbmake/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/nbmake/default.nix b/pkgs/development/python-modules/nbmake/default.nix
index d070f39853cb..c6cb6168c53d 100644
--- a/pkgs/development/python-modules/nbmake/default.nix
+++ b/pkgs/development/python-modules/nbmake/default.nix
@@ -60,6 +60,9 @@ buildPythonPackage rec {
     export HOME=$(mktemp -d)
   '';
 
+  # https://github.com/treebeardtech/nbmake/issues/129
+  doCheck = false;
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
