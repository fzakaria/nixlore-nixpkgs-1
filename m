From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] WIP: python3Packages.pytestCheckXfailHook: init
Date: Sun, 29 Oct 2023 16:40:44 +0000
Message-ID: <264175.c1784162638@nixpkgs.nixlore.dev>
In-Reply-To: <264175@nixpkgs.nixlore.dev>
References: <264175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264175#issuecomment-1784162638
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we make it such that `pytestCheckNetworkXfailHook` automatically adds `pytestCheckHook`?

Something like this?
```diff
diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 894fe7166f8a..f37bb95ce6f4 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -103,10 +103,11 @@ in {
       };
     } ./pytest-check-hook.sh) {};
 
-  pytestCheckNetworkXfailHook = callPackage ({ makePythonHook, pytest-nixpkgs-network-xfail }:
+  pytestCheckNetworkXfailHook = callPackage ({ makePythonHook, pytestCheckHook, pytest-nixpkgs-network-xfail }:
     makePythonHook {
       name = "pytest-check-xfail-hook";
       propagatedBuildInputs = [
+        pytestCheckHook
         pytest-nixpkgs-network-xfail
       ];
     } ./pytest-check-xfail-hook.sh) {};
```
EDIT: added
