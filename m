From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.wandb: disable additional test that breaks when run in sandbox
Date: Fri, 11 Jul 2025 18:09:33 +0000
Message-ID: <424371.patch.2d0d7334466f@nixpkgs.nixlore.dev>
In-Reply-To: <424371@nixpkgs.nixlore.dev>
References: <424371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424371/commits/2d0d7334466fa1c0c7dafb6521c2f2d0ea183d2b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wandb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 40cb21f02372..fc044bacaccd 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -368,6 +368,7 @@ buildPythonPackage rec {
 
       # HandleAbandonedError / SystemExit when run in sandbox
       "test_makedirs_raises_oserror__uses_temp_dir"
+      "test_no_root_dir_access__uses_temp_dir"
 
       # AssertionError: Not all requests have been executed
       "test_image_refs"
