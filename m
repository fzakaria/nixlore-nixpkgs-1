From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.librosa: disable on python3.13
Date: Fri, 14 Feb 2025 17:02:20 +0000
Message-ID: <382097.patch.4840ab7258c8@nixpkgs.nixlore.dev>
In-Reply-To: <382097@nixpkgs.nixlore.dev>
References: <382097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382097/commits/4840ab7258c81090e40e3332ed1d9d5523ae7001
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/librosa/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/librosa/default.nix b/pkgs/development/python-modules/librosa/default.nix
index 2479c885aaee..c8489e4a97e8 100644
--- a/pkgs/development/python-modules/librosa/default.nix
+++ b/pkgs/development/python-modules/librosa/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  pythonAtLeast,
   fetchFromGitHub,
   fetchpatch2,
 
@@ -40,6 +41,8 @@ buildPythonPackage rec {
   version = "0.10.2.post1";
   pyproject = true;
 
+  disabled = pythonAtLeast "3.13";
+
   src = fetchFromGitHub {
     owner = "librosa";
     repo = "librosa";
