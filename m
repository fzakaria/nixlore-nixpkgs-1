From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.radon: fix build by relaxing mando
Date: Tue, 05 Nov 2024 12:16:00 +0000
Message-ID: <353813.patch.ee673e603c98@nixpkgs.nixlore.dev>
In-Reply-To: <353813@nixpkgs.nixlore.dev>
References: <353813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353813/commits/ee673e603c986cbdb444e0e656d6e3c8e3f13c12
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/radon/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/radon/default.nix b/pkgs/development/python-modules/radon/default.nix
index 007368986c82..6a9baf65e6a6 100644
--- a/pkgs/development/python-modules/radon/default.nix
+++ b/pkgs/development/python-modules/radon/default.nix
@@ -45,6 +45,10 @@ buildPythonPackage rec {
     colorama
   ];
 
+  pythonRelaxDeps = [
+    "mando"
+  ];
+
   optional-dependencies = {
     toml = [ tomli ];
   };
