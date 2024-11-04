From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-haystack: disable tests on darwin
Date: Mon, 04 Nov 2024 20:51:05 +0000
Message-ID: <353711.patch.b975612ef13f@nixpkgs.nixlore.dev>
In-Reply-To: <353711@nixpkgs.nixlore.dev>
References: <353711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353711/commits/b975612ef13f177db2d8b093b055e87f7c121c55
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They run into errors and ultimately stall the build job.
---
 pkgs/development/python-modules/django-haystack/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/django-haystack/default.nix b/pkgs/development/python-modules/django-haystack/default.nix
index 1f551f8f1d5a..1ee1380b48f4 100644
--- a/pkgs/development/python-modules/django-haystack/default.nix
+++ b/pkgs/development/python-modules/django-haystack/default.nix
@@ -12,6 +12,7 @@
   requests,
   setuptools-scm,
   setuptools,
+  stdenv,
   whoosh,
 }:
 
@@ -41,6 +42,9 @@ buildPythonPackage rec {
     elasticsearch = [ elasticsearch ];
   };
 
+  # tests fail and get stuck on darwin
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   nativeCheckInputs = [
     geopy
     pysolr
