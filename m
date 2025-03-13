From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.wandb: add eval-type-backport to dependencies
Date: Thu, 13 Mar 2025 19:32:04 +0000
Message-ID: <389616.patch.b7024f4945dd@nixpkgs.nixlore.dev>
In-Reply-To: <389616@nixpkgs.nixlore.dev>
References: <389616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389616/commits/b7024f4945dd3f5e3fca633900c5696bc7577bd0
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wandb/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/wandb/default.nix b/pkgs/development/python-modules/wandb/default.nix
index 32fd5a5b7549..b9405d748218 100644
--- a/pkgs/development/python-modules/wandb/default.nix
+++ b/pkgs/development/python-modules/wandb/default.nix
@@ -32,6 +32,7 @@
   setproctitle,
   setuptools,
   pythonOlder,
+  eval-type-backport,
   typing-extensions,
 
   # tests
@@ -192,6 +193,9 @@ buildPythonPackage rec {
       # setuptools is necessary since pkg_resources is required at runtime.
       setuptools
     ]
+    ++ lib.optionals (pythonOlder "3.10") [
+      eval-type-backport
+    ]
     ++ lib.optionals (pythonOlder "3.12") [
       typing-extensions
     ];
