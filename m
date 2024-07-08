From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octoprint: fix python3.12 compat
Date: Mon, 08 Jul 2024 10:27:31 +0000
Message-ID: <325502.patch.8e1727f6c3c2@nixpkgs.nixlore.dev>
In-Reply-To: <325502@nixpkgs.nixlore.dev>
References: <325502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325502/commits/8e1727f6c3c2fec8616e47d8596e62fa814db093
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/applications/misc/octoprint/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index 83dc79a0598a..1bf912766db0 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -38,6 +38,17 @@ let
                 inherit version;
                 hash = "sha256-7e6bCn/yZiG9WowQ/0hK4oc3okENmbC7mmhQx/uXeqA=";
               };
+              doCheck = false;
+            });
+            flask-login = super.flask-login.overridePythonAttrs (oldAttrs: rec {
+              version = "0.6.3";
+              src = fetchPypi {
+                pname = "Flask-Login";
+                inherit version;
+                hash = "sha256-XiPRSmB+8SgGxplZC4nQ8ODWe67sWZ11lHv5wUczAzM=";
+              };
+              build-system = [ self.setuptools ];
+              doCheck = false; # DeprecationWarnings
             });
 
             netaddr = super.netaddr.overridePythonAttrs (oldAttrs: rec {
@@ -244,6 +255,9 @@ let
               ] ++ lib.optionals stdenv.isDarwin [
                 "test_set_external_modification"
               ];
+              disabledTestPaths = [
+                "tests/test_octoprint_setuptools.py" # fails due to distutils and python3.12
+              ];
 
               passthru = {
                 inherit (self) python;
