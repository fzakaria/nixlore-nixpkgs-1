From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.sipyco: fix darwin tests
Date: Sun, 03 Nov 2024 02:49:23 +0000
Message-ID: <353265.patch.5edbe2f6da2f@nixpkgs.nixlore.dev>
In-Reply-To: <353265@nixpkgs.nixlore.dev>
References: <353265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353265/commits/5edbe2f6da2f6fef64eb1d93f1de056eb8ae5e3a
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sipyco/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/sipyco/default.nix b/pkgs/development/python-modules/sipyco/default.nix
index 757dc02c3660..277aa4961f3d 100644
--- a/pkgs/development/python-modules/sipyco/default.nix
+++ b/pkgs/development/python-modules/sipyco/default.nix
@@ -27,6 +27,8 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "sipyco" ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "Simple Python Communications - used by the ARTIQ experimental control package";
     mainProgram = "sipyco_rpctool";
