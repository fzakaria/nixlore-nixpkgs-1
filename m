From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.desktop-notifier: 5.0.1 -> 6.0.0
Date: Wed, 11 Sep 2024 07:17:07 +0000
Message-ID: <341155.patch.fd693b3fd254@nixpkgs.nixlore.dev>
In-Reply-To: <341155@nixpkgs.nixlore.dev>
References: <341155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341155/commits/fd693b3fd2541b2a2f0eb6d9579ab5f63d4e6212
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/desktop-notifier/default.nix  | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/desktop-notifier/default.nix b/pkgs/development/python-modules/desktop-notifier/default.nix
index fd502d99eef9..a6260c35ad5f 100644
--- a/pkgs/development/python-modules/desktop-notifier/default.nix
+++ b/pkgs/development/python-modules/desktop-notifier/default.nix
@@ -4,31 +4,35 @@
   fetchFromGitHub,
   pythonOlder,
   stdenv,
+  bidict,
   packaging,
   setuptools,
-  dbus-next,
+  dbus-fast,
   rubicon-objc,
 }:
 
 buildPythonPackage rec {
   pname = "desktop-notifier";
-  version = "5.0.1";
+  version = "6.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "SamSchott";
-    repo = pname;
+    repo = "desktop-notifier";
     rev = "refs/tags/v${version}";
-    hash = "sha256-A+25T0xgUcE1NaOKNZgeP80VlEmqa137YGn3g/pwpxM=";
+    hash = "sha256-HynREkiPxv/1y1/ICVwqANIe9tAkIvdpDy4oXxQarec=";
   };
 
   build-system = [ setuptools ];
 
   dependencies =
-    [ packaging ]
-    ++ lib.optionals stdenv.isLinux [ dbus-next ]
+    [
+      bidict
+      packaging
+    ]
+    ++ lib.optionals stdenv.isLinux [ dbus-fast ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ rubicon-objc ];
 
   # no tests available, do the imports check instead
