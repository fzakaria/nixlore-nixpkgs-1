From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.testcontainers: 4.10.0 -> 4.11.0
Date: Mon, 16 Jun 2025 12:50:21 +0000
Message-ID: <417242.patch.99cced3edae4@nixpkgs.nixlore.dev>
In-Reply-To: <417242@nixpkgs.nixlore.dev>
References: <417242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417242/commits/99cced3edae42f6fdb23dc482b262afb17a8a2e0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/testcontainers/testcontainers-python/compare/refs/tags/testcontainers-v4.10.0...testcontainers-v4.11.0

Changelog: https://github.com/testcontainers/testcontainers-python/releases/tag/testcontainers-v4.11.0
---
 .../python-modules/testcontainers/default.nix    | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/testcontainers/default.nix b/pkgs/development/python-modules/testcontainers/default.nix
index 0d7f1ea955c7..6d6101b2d3e5 100644
--- a/pkgs/development/python-modules/testcontainers/default.nix
+++ b/pkgs/development/python-modules/testcontainers/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
 
   # build-system
   poetry-core,
@@ -16,16 +17,27 @@
 
 buildPythonPackage rec {
   pname = "testcontainers";
-  version = "4.10.0";
+  version = "4.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "testcontainers";
     repo = "testcontainers-python";
     tag = "testcontainers-v${version}";
-    hash = "sha256-0Pd0GxG6Qh6qMJQSMRBaoE4dqFdWewNtdHf6te5vCeE=";
+    hash = "sha256-C3TWMf1u6RU9N7COL1DGgJQdvrpGnEWRgn9V0teyW/Q=";
   };
 
+  patches = [
+    # Bypass the socket address inference logic which fails in the nix sandbox:
+    # docker.errors.DockerException: Error while fetching server API version: ('Connection aborted.', FileNotFoundError(2, 'No such file or directory'))
+    # https://github.com/testcontainers/testcontainers-python/pull/832
+    (fetchpatch {
+      name = "fix-get-docker-socket";
+      url = "https://github.com/testcontainers/testcontainers-python/pull/832/commits/a6bcc12153c17b2aa498148af8b9a8258d86476b.patch";
+      hash = "sha256-qyFAf5Hvv6zxICh4zqO1nhAyNU30n3KAaRd3lEcZDgA=";
+    })
+  ];
+
   postPatch = ''
     echo "${version}" > VERSION
   '';
