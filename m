From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beetsPackages.alternatives: 0.13.0 -> 0.13.1
Date: Wed, 29 Jan 2025 18:39:13 +0000
Message-ID: <377791.patch.34633cc9b111@nixpkgs.nixlore.dev>
In-Reply-To: <377791@nixpkgs.nixlore.dev>
References: <377791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377791/commits/34633cc9b111e85da6fd1dcf3956a3a91c860779
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added imagemagic to propagatedBuildInputs and nativeCheckInputs
to make tests pass and not rely on the webproxy for albumart
resize.
---
 pkgs/tools/audio/beets/plugins/alternatives.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/audio/beets/plugins/alternatives.nix b/pkgs/tools/audio/beets/plugins/alternatives.nix
index d2520fcaca63..d78fcf71f09d 100644
--- a/pkgs/tools/audio/beets/plugins/alternatives.nix
+++ b/pkgs/tools/audio/beets/plugins/alternatives.nix
@@ -2,27 +2,33 @@
   lib,
   fetchFromGitHub,
   beets,
+  imagemagick,
   python3Packages,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "beets-alternatives";
-  version = "0.13.0";
+  version = "0.13.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "beets-alternatives";
     owner = "geigerzaehler";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-i67Bzdh84TuVwcgwo5SgHFp1W04KF3VA6cbrFz82je0=";
+    sha256 = "sha256-+LvQC7hYtbJeWJiDEKtSFZaEtnuXZ+4mI75rrX9Sd64=";
   };
 
+  propagatedBuildInputs = [
+    imagemagick
+  ];
+
   nativeBuildInputs = [
     beets
     python3Packages.poetry-core
   ];
 
   nativeCheckInputs = with python3Packages; [
+    imagemagick
     pytestCheckHook
     pytest-cov
     mock
