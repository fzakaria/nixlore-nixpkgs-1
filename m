From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] healthchecks: preserve python3 packageOverrides
Date: Sun, 04 May 2025 22:05:16 +0000
Message-ID: <404227.patch.4e4eac35aeca@nixpkgs.nixlore.dev>
In-Reply-To: <404227@nixpkgs.nixlore.dev>
References: <404227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404227/commits/4e4eac35aeca65fffcee94c5df0f4e71a3356556
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/healthchecks/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/he/healthchecks/package.nix b/pkgs/by-name/he/healthchecks/package.nix
index c0c42962278f..a3855d20cd5a 100644
--- a/pkgs/by-name/he/healthchecks/package.nix
+++ b/pkgs/by-name/he/healthchecks/package.nix
@@ -6,12 +6,14 @@
   python3,
 }:
 let
-  py = python3.override {
+  py = python3.override (previous: {
     self = py;
-    packageOverrides = final: prev: {
-      django = prev.django_5;
-    };
-  };
+    packageOverrides = lib.composeExtensions (previous.packageOverrides or (_: _: { })) (
+      final: prev: {
+        django = prev.django_5;
+      }
+    );
+  });
 in
 py.pkgs.buildPythonApplication rec {
   pname = "healthchecks";
