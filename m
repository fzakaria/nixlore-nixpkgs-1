From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.cirq-rigetti: unbreak
Date: Sat, 31 Aug 2024 07:43:11 +0000
Message-ID: <338568.patch.550100413006@nixpkgs.nixlore.dev>
In-Reply-To: <338568@nixpkgs.nixlore.dev>
References: <338568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338568/commits/550100413006f0358e7aa53e37eb2912e1e0f1ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cirq-rigetti/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/cirq-rigetti/default.nix b/pkgs/development/python-modules/cirq-rigetti/default.nix
index 932ab71a1500..d6848fe013a4 100644
--- a/pkgs/development/python-modules/cirq-rigetti/default.nix
+++ b/pkgs/development/python-modules/cirq-rigetti/default.nix
@@ -84,9 +84,4 @@ buildPythonPackage rec {
 
   # cirq's importlib hook doesn't work here
   #pythonImportsCheck = [ "cirq_rigetti" ];
-
-  meta = cirq-core.meta // {
-    # ModuleNotFoundError: No module named 'pyquil.parser'
-    broken = lib.versionAtLeast pyquil.version "4";
-  };
 }
