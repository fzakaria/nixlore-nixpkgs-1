From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.keep: fix build
Date: Thu, 14 Nov 2024 12:32:15 +0000
Message-ID: <355897.patch.d9a1753ebdb2@nixpkgs.nixlore.dev>
In-Reply-To: <355897@nixpkgs.nixlore.dev>
References: <355897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355897/commits/d9a1753ebdb2f77d3b70cc023abe47600f2f7695
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keep/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/keep/default.nix b/pkgs/development/python-modules/keep/default.nix
index 249551dc7201..dd40cadb4f56 100644
--- a/pkgs/development/python-modules/keep/default.nix
+++ b/pkgs/development/python-modules/keep/default.nix
@@ -19,10 +19,14 @@ buildPythonPackage rec {
     hash = "sha256-Brwvu/Zevr8sOE3KAwakDDzVMc2VoFxIb1orXAes2U0=";
   };
 
-  build-system = [ flit-core ];
+  build-system = [
+    flit-core
+  ];
 
   dependencies = [
     click
+    requests
+    terminaltables3
     pygithub
     requests
     terminaltables3
