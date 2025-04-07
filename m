From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.desktop-notifier: 6.0.0 -> 6.1.0
Date: Mon, 07 Apr 2025 08:00:41 +0000
Message-ID: <396758.patch.a31f2d27b236@nixpkgs.nixlore.dev>
In-Reply-To: <396758@nixpkgs.nixlore.dev>
References: <396758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396758/commits/a31f2d27b23613e2d0f72af537b8c4ae627506df
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/desktop-notifier/default.nix    | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/desktop-notifier/default.nix b/pkgs/development/python-modules/desktop-notifier/default.nix
index be377210b9fd..b820afbbd28d 100644
--- a/pkgs/development/python-modules/desktop-notifier/default.nix
+++ b/pkgs/development/python-modules/desktop-notifier/default.nix
@@ -1,28 +1,29 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
-  fetchFromGitHub,
   pythonOlder,
-  stdenv,
+  fetchFromGitHub,
+  setuptools,
   bidict,
   packaging,
-  setuptools,
+  typing-extensions,
   dbus-fast,
   rubicon-objc,
 }:
 
 buildPythonPackage rec {
   pname = "desktop-notifier";
-  version = "6.0.0";
+  version = "6.1.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "SamSchott";
     repo = "desktop-notifier";
     tag = "v${version}";
-    hash = "sha256-HynREkiPxv/1y1/ICVwqANIe9tAkIvdpDy4oXxQarec=";
+    hash = "sha256-cSeEekjX9NeoEoe9mDokCanK5zrawyvdHK1c4RJ9kSk=";
   };
 
   build-system = [ setuptools ];
@@ -31,6 +32,7 @@ buildPythonPackage rec {
     [
       bidict
       packaging
+      typing-extensions
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ dbus-fast ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ rubicon-objc ];
