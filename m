From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.conda-libmamba-solver: add missing dependency
Date: Wed, 09 Jul 2025 20:11:38 +0000
Message-ID: <423885.patch.93b02556ec6c@nixpkgs.nixlore.dev>
In-Reply-To: <423885@nixpkgs.nixlore.dev>
References: <423885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423885/commits/93b02556ec6c4f01e82c3c534e57354a2ee3a927
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/conda-libmamba-solver/default.nix            | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/conda-libmamba-solver/default.nix b/pkgs/development/python-modules/conda-libmamba-solver/default.nix
index 26b6e17c0f44..ea4c9e0f4d03 100644
--- a/pkgs/development/python-modules/conda-libmamba-solver/default.nix
+++ b/pkgs/development/python-modules/conda-libmamba-solver/default.nix
@@ -5,6 +5,7 @@
   hatchling,
   hatch-vcs,
   boltons,
+  libmambapy,
 }:
 buildPythonPackage rec {
   pname = "conda-libmamba-solver";
@@ -26,6 +27,7 @@ buildPythonPackage rec {
 
   dependencies = [
     boltons
+    libmambapy
   ];
 
   # this package depends on conda for the import to run successfully, but conda depends on this package to execute.
