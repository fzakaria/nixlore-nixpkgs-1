From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lacus: 1.9.0 -> 1.10.0
Date: Fri, 12 Jul 2024 15:05:59 +0000
Message-ID: <326580.patch.7fce0b5b3064@nixpkgs.nixlore.dev>
In-Reply-To: <326580@nixpkgs.nixlore.dev>
References: <326580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326580/commits/7fce0b5b3064d57d1ff69fb149a0ea2e9854c8a2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ail-project/lacus/compare/refs/tags/v1.9.0...v1.10.0

Changelog: https://github.com/ail-project/lacus/releases/tag/v1.10.0
---
 pkgs/by-name/la/lacus/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lacus/package.nix b/pkgs/by-name/la/lacus/package.nix
index 0f62ff18fed5..5350408e8c0a 100644
--- a/pkgs/by-name/la/lacus/package.nix
+++ b/pkgs/by-name/la/lacus/package.nix
@@ -5,16 +5,21 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "lacus";
-  version = "1.9.0";
+  version = "1.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ail-project";
     repo = "lacus";
     rev = "refs/tags/v${version}";
-    hash = "sha256-VFNW13PupJOroIhqnuLOq3mqU9nXEy1hmjHBQfErSN8=";
+    hash = "sha256-5KddApwaN4t+QRaQTqIXuYStuPxKq3v6pRknBusAcbM=";
   };
 
+  pythonRelaxDeps = [
+    "psutil"
+    "redis"
+  ];
+
   build-system = with python3.pkgs; [
     poetry-core
   ];
