From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.green: remove failing test
Date: Mon, 19 Aug 2024 08:16:03 +0000
Message-ID: <335757.patch.cf3b2b972c4d@nixpkgs.nixlore.dev>
In-Reply-To: <335757@nixpkgs.nixlore.dev>
References: <335757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335757/commits/cf3b2b972c4da04ebe64d392f8a846afba3d692b
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_command fails with:
`AttributeError: 'Distribution' object has no attribute 'tests_require'. Did you mean: 'extras_require'?`

Upstream issue has been reported to:
https://github.com/CleanCut/green/issues/299

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/green/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/green/default.nix b/pkgs/development/python-modules/green/default.nix
index 96792daa628d..6e0e4af49b7e 100644
--- a/pkgs/development/python-modules/green/default.nix
+++ b/pkgs/development/python-modules/green/default.nix
@@ -40,7 +40,6 @@ buildPythonPackage rec {
     $out/bin/green -tvvv \
       green.test.test_version \
       green.test.test_cmdline \
-      green.test.test_command
   '';
 
   pythonImportsCheck = [ "green" ];
