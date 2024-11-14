From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.celery-redbeat: drop path, unbreak
Date: Thu, 14 Nov 2024 19:07:56 +0000
Message-ID: <355967.patch.b28b7e1a152e@nixpkgs.nixlore.dev>
In-Reply-To: <355967@nixpkgs.nixlore.dev>
References: <355967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355967/commits/b28b7e1a152ec934db3bf34f72ecda202d6da8c0
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0343e9308d0f0ebd6b6d182b0207150461eacd6c)
---
 .../python-modules/celery-redbeat/default.nix            | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/python-modules/celery-redbeat/default.nix b/pkgs/development/python-modules/celery-redbeat/default.nix
index 2635818a9b37..7483b6d3d91c 100644
--- a/pkgs/development/python-modules/celery-redbeat/default.nix
+++ b/pkgs/development/python-modules/celery-redbeat/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   python-dateutil,
   celery,
   redis,
@@ -25,14 +24,6 @@ buildPythonPackage rec {
     hash = "sha256-lAEbhRTp0jYrCgHaTvPrl+lW1NRezmmTqAnUmLdpVwY=";
   };
 
-  patches = [
-    (fetchpatch {
-      # celery 5.3.0 support
-      url = "https://github.com/sibson/redbeat/commit/4240e17172a4d9d2744d5c4da3cfca0e0a024e2e.patch";
-      hash = "sha256-quEfSFhv0sIpsKHX1CpFhbMC8LYXA8NASWYU8MMYPSk=";
-    })
-  ];
-
   propagatedBuildInputs = [
     celery
     python-dateutil
