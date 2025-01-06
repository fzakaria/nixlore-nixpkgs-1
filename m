From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.monai: relax numpy<2 constraint
Date: Mon, 06 Jan 2025 17:46:22 +0000
Message-ID: <371508.patch.a6741d03785c@nixpkgs.nixlore.dev>
In-Reply-To: <371508@nixpkgs.nixlore.dev>
References: <371508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371508/commits/a6741d03785c100adf0a353f386823d5c6557859
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/monai/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/monai/default.nix b/pkgs/development/python-modules/monai/default.nix
index 08d71db21190..5c6d7455c2bb 100644
--- a/pkgs/development/python-modules/monai/default.nix
+++ b/pkgs/development/python-modules/monai/default.nix
@@ -45,6 +45,8 @@ buildPythonPackage rec {
     torch
   ];
 
+  pythonRelaxDeps = [ "numpy" ]; # supported; see https://github.com/Project-MONAI/MONAI/pull/7857
+
   env.BUILD_MONAI = 1;
 
   doCheck = false; # takes too long; tries to download data
