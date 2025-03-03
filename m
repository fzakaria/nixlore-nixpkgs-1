From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.datafusion: fix build
Date: Mon, 03 Mar 2025 23:21:38 +0000
Message-ID: <386867.patch.8152e5409d5e@nixpkgs.nixlore.dev>
In-Reply-To: <386867@nixpkgs.nixlore.dev>
References: <386867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386867/commits/8152e5409d5e6bfc1210baba2153e63f43174f36
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/290691235
---
 pkgs/development/python-modules/datafusion/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/datafusion/default.nix b/pkgs/development/python-modules/datafusion/default.nix
index 46d27a50e93e..3584e4be235f 100644
--- a/pkgs/development/python-modules/datafusion/default.nix
+++ b/pkgs/development/python-modules/datafusion/default.nix
@@ -69,7 +69,8 @@ buildPythonPackage rec {
 
   dependencies = [
     pyarrow
-  ] ++ lib.optionals (pythonOlder "3.13") [ typing-extensions ];
+    typing-extensions
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
