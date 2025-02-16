From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-on-whales: Fix pydantic dependency check
Date: Sun, 16 Feb 2025 00:35:15 +0000
Message-ID: <382451.patch.bcdaa691e448@nixpkgs.nixlore.dev>
In-Reply-To: <382451@nixpkgs.nixlore.dev>
References: <382451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382451/commits/bcdaa691e4484682c0e3c3a45c3cd53c93d27948
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/python-on-whales/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/python-on-whales/default.nix b/pkgs/development/python-modules/python-on-whales/default.nix
index bbe238cde817..193445b227a8 100644
--- a/pkgs/development/python-modules/python-on-whales/default.nix
+++ b/pkgs/development/python-modules/python-on-whales/default.nix
@@ -34,6 +34,12 @@ buildPythonPackage rec {
     typer
   ];
 
+  # pythonRuntimeDepsCheck evaluates the more complex expression to 1.10.16 (!) and fails
+  configurePhase = ''
+    substituteInPlace requirements.txt \
+      --replace-fail "pydantic>=2,<3,!=2.0.*" "pydantic>=2.10.0,<3"
+  '';
+
   doCheck = false; # majority of tests require Docker and/or network access
 
   pythonImportsCheck = [ "python_on_whales" ];
