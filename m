From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-dbusmock: backport test fix for bluez 5.79
Date: Tue, 26 Nov 2024 23:07:36 +0000
Message-ID: <359455.patch.0f9885794765@nixpkgs.nixlore.dev>
In-Reply-To: <359455@nixpkgs.nixlore.dev>
References: <359455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359455/commits/0f9885794765faef61b38e571a6baaba5d1c3e65
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 83b7cf4a00c0 ("bluez: 5.78 -> 5.79")
---
 pkgs/development/python-modules/python-dbusmock/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/python-dbusmock/default.nix b/pkgs/development/python-modules/python-dbusmock/default.nix
index d39f44084d50..96f48d0ebd01 100644
--- a/pkgs/development/python-modules/python-dbusmock/default.nix
+++ b/pkgs/development/python-modules/python-dbusmock/default.nix
@@ -52,6 +52,11 @@ buildPythonPackage rec {
       url = "https://github.com/martinpitt/python-dbusmock/commit/4b99cff50e8c741f20aef4527b27ccdb2a4053d2.patch";
       hash = "sha256-Xcovv44JeuTvPAtXWJvWE+MxlyloClSJGKZz+C3P5bE=";
     })
+    (fetchpatch {
+      name = "tests-bluez-5.79.patch";
+      url = "https://github.com/martinpitt/python-dbusmock/commit/d5e449bff924ea2b2837843237fbb5d9751c4f89.patch";
+      hash = "sha256-CafQ/RhFynjI9eY4Xeu5yS+a29ZiJJnSYUmd74/2Dpg=";
+    })
   ];
 
   build-system = [
