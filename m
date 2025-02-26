From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.stable-baselines3: relax gymnasium dependency
Date: Wed, 26 Feb 2025 12:29:43 +0000
Message-ID: <385238.patch.3136883b5aee@nixpkgs.nixlore.dev>
In-Reply-To: <385238@nixpkgs.nixlore.dev>
References: <385238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385238/commits/3136883b5aee0227e3acd9e93e5c7da6669ee321
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stable-baselines3/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/stable-baselines3/default.nix b/pkgs/development/python-modules/stable-baselines3/default.nix
index 0cca87dd9857..2963770bf252 100644
--- a/pkgs/development/python-modules/stable-baselines3/default.nix
+++ b/pkgs/development/python-modules/stable-baselines3/default.nix
@@ -34,6 +34,10 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "gymnasium"
+  ];
+
   dependencies = [
     cloudpickle
     gymnasium
