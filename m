From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] fixes
Date: Sat, 24 May 2025 14:43:14 +0000
Message-ID: <410550.patch.a16f8f1d7f68@nixpkgs.nixlore.dev>
In-Reply-To: <410550@nixpkgs.nixlore.dev>
References: <410550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410550/commits/a16f8f1d7f6843ff88b09b5a8090e2c15177d76e
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-filingcabinet/default.nix            | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/django-filingcabinet/default.nix b/pkgs/development/python-modules/django-filingcabinet/default.nix
index 19c27bc950ec..3817e30214ff 100644
--- a/pkgs/development/python-modules/django-filingcabinet/default.nix
+++ b/pkgs/development/python-modules/django-filingcabinet/default.nix
@@ -110,8 +110,9 @@ buildPythonPackage rec {
     poppler-utils
     pytest-django
     pytest-factoryboy
-    pytest-playwright
     pytestCheckHook
+  ] ++ lib.optionals (!stdenv.hostPlatform.isRiscV) [
+    pytest-playwright
   ];
 
   disabledTests = [
