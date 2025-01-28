From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.arelle: disable for now
Date: Tue, 28 Jan 2025 18:31:30 +0000
Message-ID: <377606.patch.ab9d0650b093@nixpkgs.nixlore.dev>
In-Reply-To: <377606@nixpkgs.nixlore.dev>
References: <377606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377606/commits/ab9d0650b09329d4ef81ed1fa53b941f65fb5b90
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arelle/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/arelle/default.nix b/pkgs/development/python-modules/arelle/default.nix
index 0ff14b8ba71e..6348b5aa9d72 100644
--- a/pkgs/development/python-modules/arelle/default.nix
+++ b/pkgs/development/python-modules/arelle/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  pythonAtLeast,
   fetchFromGitHub,
 
   setuptools,
@@ -47,6 +48,8 @@ buildPythonPackage rec {
   version = "2.30.25";
   pyproject = true;
 
+  disabled = pythonAtLeast "3.13"; # Note: when updating, check if this is still needed
+
   src = fetchFromGitHub {
     owner = "Arelle";
     repo = "Arelle";
