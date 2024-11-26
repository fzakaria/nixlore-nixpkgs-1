From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.asteroid-filterbanks: make linting dependencies optional
Date: Tue, 26 Nov 2024 18:12:44 +0000
Message-ID: <359359.patch.3430b30d190f@nixpkgs.nixlore.dev>
In-Reply-To: <359359@nixpkgs.nixlore.dev>
References: <359359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359359/commits/3430b30d190fd3efc134e8524ab5a3b324fd548c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/asteroid-filterbanks/default.nix      | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asteroid-filterbanks/default.nix b/pkgs/development/python-modules/asteroid-filterbanks/default.nix
index 7d9572365959..56612467eb04 100644
--- a/pkgs/development/python-modules/asteroid-filterbanks/default.nix
+++ b/pkgs/development/python-modules/asteroid-filterbanks/default.nix
@@ -33,13 +33,18 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     black
     coverage
-    librosa
     numpy
     pytest
-    scipy
     torch
   ];
 
+  optional-dependencies = {
+    all = [
+      librosa
+      scipy
+    ];
+  };
+
   pythonImportsCheck = [ "asteroid_filterbanks" ];
 
   meta = with lib; {
