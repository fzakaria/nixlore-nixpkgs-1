From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dendropy: switch to paup-cli from paup
Date: Wed, 11 Sep 2024 22:44:19 +0000
Message-ID: <341265.patch.4fc7130a3255@nixpkgs.nixlore.dev>
In-Reply-To: <341265@nixpkgs.nixlore.dev>
References: <341265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341265/commits/4fc7130a3255ad8c7b3f244848c2730616c0d8e2
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dendropy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dendropy/default.nix b/pkgs/development/python-modules/dendropy/default.nix
index 8cc15b7210c7..37336cddb4a7 100644
--- a/pkgs/development/python-modules/dendropy/default.nix
+++ b/pkgs/development/python-modules/dendropy/default.nix
@@ -7,12 +7,12 @@
   pythonOlder,
   nix-update-script,
   setuptools,
-  paup,
+  paup-cli,
   paupIntegration ? false,
 }:
 
 let
-  paupPath = if paupIntegration then lib.getExe paup else "NONE";
+  paupPath = if paupIntegration then lib.getExe paup-cli else "NONE";
 in
 buildPythonPackage rec {
   pname = "dendropy";
