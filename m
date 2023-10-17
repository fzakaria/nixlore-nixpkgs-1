From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python311Packages.social-auth-app-django: add format
Date: Tue, 17 Oct 2023 22:35:29 +0000
Message-ID: <261734.patch.d7ee0417aa6a@nixpkgs.nixlore.dev>
In-Reply-To: <261734@nixpkgs.nixlore.dev>
References: <261734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261734/commits/d7ee0417aa6a88cc5ab6b7454846eda32a950732
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- disable on unsupported Python releases
---
 .../python-modules/social-auth-app-django/default.nix         | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/social-auth-app-django/default.nix b/pkgs/development/python-modules/social-auth-app-django/default.nix
index b9372f196a80..a8fd2503dbe0 100644
--- a/pkgs/development/python-modules/social-auth-app-django/default.nix
+++ b/pkgs/development/python-modules/social-auth-app-django/default.nix
@@ -4,11 +4,15 @@
 , social-auth-core
 , django
 , python
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "social-auth-app-django";
   version = "5.4.0";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "python-social-auth";
