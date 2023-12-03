From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tandoor: Add missing debug package
Date: Sun, 03 Dec 2023 13:23:07 +0000
Message-ID: <271862.patch.591826e910f5@nixpkgs.nixlore.dev>
In-Reply-To: <271862@nixpkgs.nixlore.dev>
References: <271862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271862/commits/591826e910f53c35b2b6caa3905839e17ca558a2
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this package, setting DEBUG=1 will crash tandoor on startup
---
 pkgs/applications/misc/tandoor-recipes/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/tandoor-recipes/default.nix b/pkgs/applications/misc/tandoor-recipes/default.nix
index f5ce961e401a..b3ed027d4d11 100644
--- a/pkgs/applications/misc/tandoor-recipes/default.nix
+++ b/pkgs/applications/misc/tandoor-recipes/default.nix
@@ -63,6 +63,7 @@ python.pkgs.pythonPackages.buildPythonPackage rec {
     django-cleanup
     django-cors-headers
     django-crispy-forms
+    django-debug-toolbar
     django-hcaptcha
     django-js-reverse
     django-oauth-toolkit
