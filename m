From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.tlsh: enable pythonImportsCheck
Date: Fri, 27 Sep 2024 03:10:42 +0000
Message-ID: <344783.patch.88a8c2dcbdc4@nixpkgs.nixlore.dev>
In-Reply-To: <344783@nixpkgs.nixlore.dev>
References: <344783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344783/commits/88a8c2dcbdc4ff7e795723c9585751714cc67a84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tlsh/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/tlsh/default.nix b/pkgs/development/python-modules/tlsh/default.nix
index 1fa605ccee2d..afe2315b8751 100644
--- a/pkgs/development/python-modules/tlsh/default.nix
+++ b/pkgs/development/python-modules/tlsh/default.nix
@@ -29,6 +29,8 @@ buildPythonPackage rec {
     cd ../py_ext
   '';
 
+  pythonImportsCheck = [ "tlsh" ];
+
   meta = with lib; {
     description = "Trend Micro Locality Sensitive Hash";
     homepage = "https://tlsh.org/";
