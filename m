From: "Florian Agbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linien-common: Fix rpyc version requirement
Date: Tue, 23 Jan 2024 02:16:31 +0000
Message-ID: <283067.patch.e0549ced70c2@nixpkgs.nixlore.dev>
In-Reply-To: <283067@nixpkgs.nixlore.dev>
References: <283067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283067/commits/e0549ced70c254221284a882f693e2a45a106ecc
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/linien-common/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/linien-common/default.nix b/pkgs/development/python-modules/linien-common/default.nix
index de05fab7f74d..e9de1c90f598 100644
--- a/pkgs/development/python-modules/linien-common/default.nix
+++ b/pkgs/development/python-modules/linien-common/default.nix
@@ -38,6 +38,13 @@ buildPythonPackage rec {
     appdirs
   ];
 
+  # Temporarily fix rpyc version requirement before upstream switch to latest
+  # See: https://github.com/linien-org/pyrp3/pull/10#pullrequestreview-1585887668
+  preConfigure = ''
+    substituteInPlace setup.py \
+      --replace "rpyc>=4.0,<5.0" "rpyc"
+  '';
+
   pythonImportsCheck = [ "linien_common" ];
 
   passthru.tests = {
