From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.macholib: build on all platforms
Date: Fri, 04 Oct 2024 15:53:08 +0000
Message-ID: <346455.patch.01ad98521606@nixpkgs.nixlore.dev>
In-Reply-To: <346455@nixpkgs.nixlore.dev>
References: <346455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346455/commits/01ad98521606536f153152f2ba42562f6fdff6ee
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/macholib/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/macholib/default.nix b/pkgs/development/python-modules/macholib/default.nix
index f58bcfe18057..6bf2ec3eeeb7 100644
--- a/pkgs/development/python-modules/macholib/default.nix
+++ b/pkgs/development/python-modules/macholib/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pythonOlder,
@@ -32,6 +33,8 @@ buildPythonPackage rec {
       typing-extensions
     ];
 
+  # Checks assume to find darwin specific libraries
+  doCheck = stdenv.buildPlatform.isDarwin;
   nativeCheckInputs = [
     unittestCheckHook
   ];
@@ -49,7 +52,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/ronaldoussoren/macholib";
     changelog = "https://github.com/ronaldoussoren/macholib/releases/tag/v${version}";
     license = licenses.mit;
-    platforms = platforms.darwin;
     maintainers = with maintainers; [ eveeifyeve ];
   };
 }
