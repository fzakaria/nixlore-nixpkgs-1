From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.cirq-aqt: replace broken dependency substitution with relaxed dep
Date: Fri, 16 May 2025 19:52:47 +0000
Message-ID: <407718.patch.7c87d328a88b@nixpkgs.nixlore.dev>
In-Reply-To: <407718@nixpkgs.nixlore.dev>
References: <407718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407718/commits/7c87d328a88b1d3dfe7e94cf7b08be1aca987e04
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cirq-aqt/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/cirq-aqt/default.nix b/pkgs/development/python-modules/cirq-aqt/default.nix
index 6e20f84d26e6..58ceb5c600b2 100644
--- a/pkgs/development/python-modules/cirq-aqt/default.nix
+++ b/pkgs/development/python-modules/cirq-aqt/default.nix
@@ -13,13 +13,12 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/${pname}";
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace-fail "requests~=2.18" "requests"
-  '';
-
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "requests"
+  ];
+
   dependencies = [
     cirq-core
     requests
