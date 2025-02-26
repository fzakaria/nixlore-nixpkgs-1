From: "Malik" <abdelmalik.najhi@stud.hs-kempten.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] systemdunitparser: add nix-update-script
Date: Wed, 26 Feb 2025 18:13:44 +0000
Message-ID: <385337.patch.ee33650a84c1@nixpkgs.nixlore.dev>
In-Reply-To: <385337@nixpkgs.nixlore.dev>
References: <385337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385337/commits/ee33650a84c196187367167c6d31b74e05403543
X-GitHub-Login: malikwirin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/systemdunitparser/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/systemdunitparser/default.nix b/pkgs/development/python-modules/systemdunitparser/default.nix
index 11307c5cfe71..0b3431c06680 100644
--- a/pkgs/development/python-modules/systemdunitparser/default.nix
+++ b/pkgs/development/python-modules/systemdunitparser/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   setuptools,
   wheel,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -27,6 +28,8 @@ buildPythonPackage rec {
     "SystemdUnitParser"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "SystemdUnitParser is an extension to Python's configparser.RawConfigParser to properly parse systemd unit files";
     homepage = "https://github.com/sgallagher/systemdunitparser";
