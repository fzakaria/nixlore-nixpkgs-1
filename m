From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.import-expression: 1.1.4 -> 1.1.5
Date: Mon, 27 May 2024 02:23:21 +0000
Message-ID: <314735.c2132530862@nixpkgs.nixlore.dev>
In-Reply-To: <314735@nixpkgs.nixlore.dev>
References: <314735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314735#issuecomment-2132530862
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might want something like:
```
diff --git a/pkgs/development/python-modules/import-expression/default.nix b/pkgs/development/python-modules/import-expression/default.nix
index 3407aa277152..34f49401996d 100644
--- a/pkgs/development/python-modules/import-expression/default.nix
+++ b/pkgs/development/python-modules/import-expression/default.nix
@@ -6,6 +6,7 @@
   pytestCheckHook,
   astunparse,
   setuptools,
+  pythonAtLeast,
 }:
 buildPythonPackage rec {
   pname = "import-expression";
@@ -36,6 +37,7 @@ buildPythonPackage rec {
       psfl
     ];
     mainProgram = "import-expression";
+    broken = pythonAtLeast "3.12";
     maintainers = with lib.maintainers; [ lychee ];
   };
 }
```

or fix the issue
