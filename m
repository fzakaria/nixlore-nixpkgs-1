From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] python312Packages.icalevents: fix compatibility with icalendar v6
Date: Thu, 18 Jul 2024 17:04:41 +0000
Message-ID: <328227.patch.6a037c56377a@nixpkgs.nixlore.dev>
In-Reply-To: <328227@nixpkgs.nixlore.dev>
References: <328227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328227/commits/6a037c56377aad9262b3c3a21917379d54d82905
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/icalevents/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/icalevents/default.nix b/pkgs/development/python-modules/icalevents/default.nix
index 8c0839590676..b5303060948c 100644
--- a/pkgs/development/python-modules/icalevents/default.nix
+++ b/pkgs/development/python-modules/icalevents/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   pythonOlder,
   pytestCheckHook,
   poetry-core,
@@ -25,6 +26,14 @@ buildPythonPackage rec {
     hash = "sha256-Bp+Wz88q65Gem8LyRz0A4xE5hIgOD+iZ7E1UlnfFiD4=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "icalendar-v6-compat.patch";
+      url = "https://github.com/jazzband/icalevents/commit/fa925430bd63e46b0941b84a1ae2c9a063f2f720.patch";
+      hash = "sha256-MeRC3iJ5raKvl9udzv/44Vs34LxSzq1S6VVKAVFSpiY=";
+    })
+  ];
+
   build-system = [
     poetry-core
   ];
