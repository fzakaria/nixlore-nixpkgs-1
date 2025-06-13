From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.granian: passthru paperless tests
Date: Fri, 13 Jun 2025 23:13:24 +0000
Message-ID: <416559.patch.505325358ddc@nixpkgs.nixlore.dev>
In-Reply-To: <416559@nixpkgs.nixlore.dev>
References: <416559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416559/commits/505325358ddc1502928eb4d33be641857490423e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/granian/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
index 2d9abab99bdc..f6a448f5a043 100644
--- a/pkgs/development/python-modules/granian/default.nix
+++ b/pkgs/development/python-modules/granian/default.nix
@@ -15,6 +15,7 @@
   httpx,
   sniffio,
   nix-update-script,
+  nixosTests,
 }:
 
 buildPythonPackage rec {
@@ -85,6 +86,10 @@ buildPythonPackage rec {
 
   passthru.updateScript = nix-update-script { };
 
+  passthru.tests = {
+    paperless-ngx = nixosTests.paperless;
+  };
+
   meta = {
     description = "Rust HTTP server for Python ASGI/WSGI/RSGI applications";
     homepage = "https://github.com/emmett-framework/granian";
