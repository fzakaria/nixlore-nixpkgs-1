From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cx-freeze: fix build
Date: Thu, 10 Jul 2025 21:33:28 +0000
Message-ID: <424161.patch.9c4c3c27af06@nixpkgs.nixlore.dev>
In-Reply-To: <424161@nixpkgs.nixlore.dev>
References: <424161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424161/commits/9c4c3c27af0676919538236efa7d5e12f5c5618b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cx-freeze/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/cx-freeze/default.nix b/pkgs/development/python-modules/cx-freeze/default.nix
index 161bd77a5c76..8cf70c8e532c 100644
--- a/pkgs/development/python-modules/cx-freeze/default.nix
+++ b/pkgs/development/python-modules/cx-freeze/default.nix
@@ -55,6 +55,8 @@ buildPythonPackage rec {
 
   buildInputs = [ ncurses ];
 
+  pythonRelaxDeps = [ "setuptools" ];
+
   pythonRemoveDeps = [ "patchelf" ];
 
   dependencies =
