From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.rx: update disable test reason
Date: Wed, 21 Aug 2024 02:30:24 +0000
Message-ID: <336219.patch.d8d49bea89b5@nixpkgs.nixlore.dev>
In-Reply-To: <336219@nixpkgs.nixlore.dev>
References: <336219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336219/commits/d8d49bea89b5fcb3a8d6826e7bc8611b0b87db21
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rx/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/rx/default.nix b/pkgs/development/python-modules/rx/default.nix
index 9bbac4b45437..f7858037dfda 100644
--- a/pkgs/development/python-modules/rx/default.nix
+++ b/pkgs/development/python-modules/rx/default.nix
@@ -22,10 +22,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ nose ];
 
-  # Some tests are nondeterministic. (`grep sleep -r tests`)
-  # test_timeout_schedule_action_cancel: https://hydra.nixos.org/build/74954646
-  # test_new_thread_scheduler_timeout: https://hydra.nixos.org/build/74949851
-  doCheck = false;
+  doCheck = false; # PyPI tarball does not provides tests
 
   pythonImportsCheck = [ "rx" ];
 
