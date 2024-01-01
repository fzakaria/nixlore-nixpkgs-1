From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-memcached: add key reverse dependencies to passthru.tests
Date: Mon, 01 Jan 2024 17:25:57 +0000
Message-ID: <278101.patch.55038d6e033e@nixpkgs.nixlore.dev>
In-Reply-To: <278101@nixpkgs.nixlore.dev>
References: <278101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278101/commits/55038d6e033eac11edc54e0ce5c739f7962b9754
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-memcached/default.nix       | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/python-memcached/default.nix b/pkgs/development/python-modules/python-memcached/default.nix
index 27a9eed537bb..faf9701f4e0a 100644
--- a/pkgs/development/python-modules/python-memcached/default.nix
+++ b/pkgs/development/python-modules/python-memcached/default.nix
@@ -4,6 +4,13 @@
 , six
 , mock
 , pytestCheckHook
+
+# for passthru.tests
+, cachy
+, cherrypy
+, freeipa
+, pymemcache
+, ws4py
 }:
 
 buildPythonPackage rec {
@@ -32,6 +39,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "memcache" ];
 
+  passthru.tests = {
+    inherit cachy cherrypy freeipa pymemcache ws4py;
+  };
+
   meta = with lib; {
     description = "Pure python memcached client";
     homepage = "https://github.com/linsomniac/python-memcached";
