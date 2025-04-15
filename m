From: "jupblb" <jupblb@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.plumbum: fix build
Date: Tue, 15 Apr 2025 08:19:33 +0000
Message-ID: <398795.patch.00606619aedb@nixpkgs.nixlore.dev>
In-Reply-To: <398795@nixpkgs.nixlore.dev>
References: <398795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398795/commits/00606619aedb670d5938210b35413f7e153f257c
X-GitHub-Login: jupblb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plumbum/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/plumbum/default.nix b/pkgs/development/python-modules/plumbum/default.nix
index be81d3e3d5dc..ea5d832f8fe9 100644
--- a/pkgs/development/python-modules/plumbum/default.nix
+++ b/pkgs/development/python-modules/plumbum/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     pytest-mock
     pytest-timeout
     pytestCheckHook
-  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
+  ];
 
   preCheck = ''
     export HOME=$TMP
