From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.cirq-regetti: relax qcs-sdk-python dep
Date: Fri, 23 May 2025 00:53:41 +0000
Message-ID: <409974.patch.b6e0f9642c4b@nixpkgs.nixlore.dev>
In-Reply-To: <409974@nixpkgs.nixlore.dev>
References: <409974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409974/commits/b6e0f9642c4be728939ac1ea0c116af310acfe4f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ba1bad39d82f3ed2ba09faf725c787d927dcef00)
---
 pkgs/development/python-modules/cirq-rigetti/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cirq-rigetti/default.nix b/pkgs/development/python-modules/cirq-rigetti/default.nix
index 209089bcf6b3..d78ad727a150 100644
--- a/pkgs/development/python-modules/cirq-rigetti/default.nix
+++ b/pkgs/development/python-modules/cirq-rigetti/default.nix
@@ -14,7 +14,10 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/${pname}";
 
-  pythonRelaxDeps = [ "pyquil" ];
+  pythonRelaxDeps = [
+    "pyquil"
+    "qcs-sdk-python"
+  ];
 
   postPatch = ''
     # Remove outdated test
