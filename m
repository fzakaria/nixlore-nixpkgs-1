From: "Jeremiah Paige" <ucodery@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.awsiotsdk: patch in correct version string
Date: Sat, 29 Mar 2025 00:15:41 +0000
Message-ID: <394143.patch.997f33736272@nixpkgs.nixlore.dev>
In-Reply-To: <394143@nixpkgs.nixlore.dev>
References: <394143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394143/commits/997f337362722b9db747e03bf60a6217426c0790
X-GitHub-Login: ucodery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awsiotsdk/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/awsiotsdk/default.nix b/pkgs/development/python-modules/awsiotsdk/default.nix
index 02da2dab2e86..f471a125350b 100644
--- a/pkgs/development/python-modules/awsiotsdk/default.nix
+++ b/pkgs/development/python-modules/awsiotsdk/default.nix
@@ -23,6 +23,11 @@ buildPythonPackage rec {
     hash = "sha256-vqx/OgQ/hgH6ULBI1I9+fD4CswQZDzfdNlhImbnQiKg=";
   };
 
+  postPatch = ''
+    substituteInPlace awsiot/__init__.py \
+      --replace-fail  "__version__ = '1.0.0-dev'" "__version__ = '${version}'"
+  '';
+
   pythonRelaxDeps = [ "awscrt" ];
 
   build-system = [ setuptools ];
