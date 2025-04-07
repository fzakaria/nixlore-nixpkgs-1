From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] flake.nix: Set formatter
Date: Mon, 07 Apr 2025 23:39:18 +0000
Message-ID: <396943.patch.c7065d2ad97e@nixpkgs.nixlore.dev>
In-Reply-To: <396943@nixpkgs.nixlore.dev>
References: <396943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396943/commits/c7065d2ad97e93b21d8d67017fd99e31f894c99c
X-GitHub-Login: b0lle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables `nix fmt`, though it won't be practically usable without
also reformatting all files, which is done in a following commit.

(cherry picked from commit 5a8296d74fd86de63fa441d238b10ccea0b72640)
---
 ci/default.nix | 1 +
 flake.nix      | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/ci/default.nix b/ci/default.nix
index 64b89f0217d9..68721e4b35a1 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -52,6 +52,7 @@ let
     in
     {
       shell = treefmtEval.config.build.devShell;
+      pkg = treefmtEval.config.build.wrapper;
     };
 
 in
diff --git a/flake.nix b/flake.nix
index 9873c1c94971..1a71f219f24f 100644
--- a/flake.nix
+++ b/flake.nix
@@ -135,6 +135,8 @@
           default = import ./shell.nix { inherit system; };
         });
 
+      formatter = forAllSystems (system: (import ./ci { inherit system; }).fmt.pkg);
+
       /**
         A nested structure of [packages](https://nix.dev/manual/nix/latest/glossary#package-attribute-set) and other values.
 
