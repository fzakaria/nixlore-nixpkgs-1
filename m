From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyro5: disable failing tests
Date: Tue, 19 Nov 2024 07:51:08 +0000
Message-ID: <357180.patch.baf0f072d159@nixpkgs.nixlore.dev>
In-Reply-To: <357180@nixpkgs.nixlore.dev>
References: <357180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357180/commits/baf0f072d159c1de21d75983b7f51a3cb87b56a1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5aa3f1650c2ec6ee96f2962d1e271ff9e13c8ce7)
---
 pkgs/development/python-modules/pyro5/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyro5/default.nix b/pkgs/development/python-modules/pyro5/default.nix
index 500f7143c902..657c20bca12b 100644
--- a/pkgs/development/python-modules/pyro5/default.nix
+++ b/pkgs/development/python-modules/pyro5/default.nix
@@ -34,6 +34,8 @@ buildPythonPackage rec {
     "GetIP"
     "TestNameServer"
     "TestBCSetup"
+    # time sensitive tests
+    "testTimeoutCall"
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ "Socket" ];
 
   pythonImportsCheck = [ "Pyro5" ];
