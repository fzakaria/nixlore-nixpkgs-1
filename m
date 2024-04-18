From: "Jack Wilsdon" <jack.wilsdon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.apprise: fix build when cross compiling
Date: Thu, 18 Apr 2024 11:08:26 +0000
Message-ID: <305031.patch.5ace5442308c@nixpkgs.nixlore.dev>
In-Reply-To: <305031@nixpkgs.nixlore.dev>
References: <305031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305031/commits/5ace5442308c30210c0727e44b443527e449d6ec
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apprise/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/apprise/default.nix b/pkgs/development/python-modules/apprise/default.nix
index 929280a61b05..20d3838e492d 100644
--- a/pkgs/development/python-modules/apprise/default.nix
+++ b/pkgs/development/python-modules/apprise/default.nix
@@ -30,6 +30,7 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
+    babel
     installShellFiles
   ];
 
@@ -43,7 +44,6 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    babel
     gntp
     paho-mqtt
     pytest-mock
