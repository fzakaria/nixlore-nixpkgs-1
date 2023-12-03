From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] python3Packages.tensorflow: python3Packages.pybind11: specify stdenv with bulidPython*.override
Date: Sun, 03 Dec 2023 23:25:12 +0000
Message-ID: <271947.patch.315a08457d1c@nixpkgs.nixlore.dev>
In-Reply-To: <271947@nixpkgs.nixlore.dev>
References: <271947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271947/commits/315a08457d1c5914007d5303c04187d7472e3116
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tensorflow/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 0201564e683f..e64ddfb1676a 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -328,8 +328,10 @@ let
         jsoncpp
         libjpeg_turbo
         libpng
-        (pybind11.overridePythonAttrs (_: {
-          inherit stdenv;
+        (pybind11.override (previousArgs: {
+          buildPythonPackage = previousArgs.buildPythonPackage.override {
+            inherit stdenv;
+          };
         }))
         snappy
         sqlite
