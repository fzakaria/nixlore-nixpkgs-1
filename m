From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python312Packages.rubicon-objc: use relaxBuildSystemRequiresHook
Date: Wed, 31 Jul 2024 15:02:21 +0000
Message-ID: <331315.patch.f2ef46b30277@nixpkgs.nixlore.dev>
In-Reply-To: <331315@nixpkgs.nixlore.dev>
References: <331315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331315/commits/f2ef46b302772c4591412087c0ddefcf9028298a
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rubicon-objc/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/rubicon-objc/default.nix b/pkgs/development/python-modules/rubicon-objc/default.nix
index f24e49364f0a..ec138062b283 100644
--- a/pkgs/development/python-modules/rubicon-objc/default.nix
+++ b/pkgs/development/python-modules/rubicon-objc/default.nix
@@ -23,11 +23,10 @@ buildPythonPackage rec {
     hash = "sha256-jQ/q2yIXJp+X4ajcbEqxXuYtYeyZJ1xTBjSlzqLuRpg=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools==69.5.1" "setuptools" \
-      --replace-fail "setuptools_scm==8.0.4" "setuptools_scm"
-  '';
+  relaxBuildSystem = [
+    "setuptools"
+    "setuptools_scm"
+  ];
 
   build-system = [
     setuptools
