From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spsdk-pyocd: fix runtime dependency check
Date: Sat, 12 Dec 2026 14:00:57 +0000
Message-ID: <601364.patch.18f56b9a23c0@nixpkgs.nixlore.dev>
In-Reply-To: <601364@nixpkgs.nixlore.dev>
References: <601364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601364/commits/18f56b9a23c04ad4be12882335b22c1289ce84f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit db9f80846fc1b66f2834f1a73f1a01f41b8fa84e)
---
 pkgs/development/python-modules/spsdk-pyocd/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/spsdk-pyocd/default.nix b/pkgs/development/python-modules/spsdk-pyocd/default.nix
index b1c220c1c4a4..be25a3c09202 100644
--- a/pkgs/development/python-modules/spsdk-pyocd/default.nix
+++ b/pkgs/development/python-modules/spsdk-pyocd/default.nix
@@ -39,6 +39,9 @@ buildPythonPackage rec {
     "pyocd"
   ];
 
+  # Prevent circular dependency: spsdk depends on spsdk-pyocd
+  pythonRemoveDeps = [ "spsdk" ];
+
   dependencies = [
     pyocd
   ];
