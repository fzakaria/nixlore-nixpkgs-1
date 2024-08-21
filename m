From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.djangorestframework: add patch for CVE-2024-21520
Date: Wed, 21 Aug 2024 20:38:59 +0000
Message-ID: <336399.patch.545b7eff65dc@nixpkgs.nixlore.dev>
In-Reply-To: <336399@nixpkgs.nixlore.dev>
References: <336399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336399/commits/545b7eff65dcda9953bd7e0f2284a699eb7ff3ab
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/djangorestframework/default.nix       | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/djangorestframework/default.nix b/pkgs/development/python-modules/djangorestframework/default.nix
index 6b969183d46f..9f3849cedca1 100644
--- a/pkgs/development/python-modules/djangorestframework/default.nix
+++ b/pkgs/development/python-modules/djangorestframework/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   coreapi,
   django,
   django-guardian,
@@ -26,6 +27,14 @@ buildPythonPackage rec {
     hash = "sha256-Fnj0n3NS3SetOlwSmGkLE979vNJnYE6i6xwVBslpNz4=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "CVE-2024-21520.patch";
+      url = "https://github.com/encode/django-rest-framework/commit/3b41f0124194430da957b119712978fa2266b642.patch";
+      hash = "sha256-1NoRlV+sqHezDo28x38GD6DpcQuUF1q3YQXEb3SUvKQ=";
+    })
+  ];
+
   propagatedBuildInputs = [
     django
     pytz
