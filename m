From: "Philippe Schaaf" <philippe.schaaf@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mark broken packages
Date: Wed, 09 Apr 2025 16:05:02 +0000
Message-ID: <397406.patch.6f19f18b964d@nixpkgs.nixlore.dev>
In-Reply-To: <397406@nixpkgs.nixlore.dev>
References: <397406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397406/commits/6f19f18b964d0d6a73c313011f3f8acb0b4e0d9a
X-GitHub-Login: snpschaaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the packages are broken due to the bump of
mdformat itself (>=0.7.19).

Signed-off-by: Philippe Schaaf <philippe.schaaf@secunet.com>
---
 pkgs/development/python-modules/mdformat-gfm-alerts/default.nix | 1 +
 pkgs/development/python-modules/mdformat-toc/default.nix        | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mdformat-gfm-alerts/default.nix b/pkgs/development/python-modules/mdformat-gfm-alerts/default.nix
index 611adff811a9..14852b7de2f2 100644
--- a/pkgs/development/python-modules/mdformat-gfm-alerts/default.nix
+++ b/pkgs/development/python-modules/mdformat-gfm-alerts/default.nix
@@ -37,5 +37,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/KyleKing/mdformat-gfm-alerts/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ sigmanificient ];
+    broken = true; # broken test due to changes in mdformat; compare https://github.com/KyleKing/mdformat-admon/issues/25
   };
 }
diff --git a/pkgs/development/python-modules/mdformat-toc/default.nix b/pkgs/development/python-modules/mdformat-toc/default.nix
index 3d4c3fe42d0f..325c85a67c29 100644
--- a/pkgs/development/python-modules/mdformat-toc/default.nix
+++ b/pkgs/development/python-modules/mdformat-toc/default.nix
@@ -38,5 +38,6 @@ buildPythonPackage rec {
       aldoborrero
       polarmutex
     ];
+    broken = true; # broken test due to changes in mdformat; compare https://github.com/KyleKing/mdformat-admon/issues/25
   };
 }
