From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/atop: fix version regex, add timeout
Date: Mon, 19 Aug 2024 20:21:29 +0000
Message-ID: <335902.patch.6acc9befeffa@nixpkgs.nixlore.dev>
In-Reply-To: <335902@nixpkgs.nixlore.dev>
References: <335902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335902/commits/6acc9befeffa6bbef01e2d8e3681e1506702c84d
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/atop.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/atop.nix b/nixos/tests/atop.nix
index f9335eecc20e..f2c488c59170 100644
--- a/nixos/tests/atop.nix
+++ b/nixos/tests/atop.nix
@@ -24,7 +24,7 @@ let assertions = rec {
 
     with subtest("binary should report the correct version"):
         pkgver = "${pkgs.atop.version}"
-        ver = re.sub(r'(?s)^Version: (\d\.\d\.\d).*', r'\1', machine.succeed("atop -V"))
+        ver = re.sub(r'(?s)^Version: (\d+\.\d+\.\d+).*', r'\1', machine.succeed("atop -V"))
         assert ver == pkgver, f"Version is `{ver}`, expected `{pkgver}`"
   '';
   atoprc = contents:
@@ -103,6 +103,9 @@ let assertions = rec {
           machine.fail("type -p atopgpud")
     '';
 };
+meta = {
+  timeout = 600;
+};
 in
 {
   justThePackage = makeTest {
@@ -120,6 +123,7 @@ in
       (netatop false)
       (atopgpu false)
     ];
+    inherit meta;
   };
   defaults = makeTest {
     name = "atop-defaults";
@@ -138,6 +142,7 @@ in
       (netatop false)
       (atopgpu false)
     ];
+    inherit meta;
   };
   minimal = makeTest {
     name = "atop-minimal";
@@ -159,6 +164,7 @@ in
       (netatop false)
       (atopgpu false)
     ];
+    inherit meta;
   };
   netatop = makeTest {
     name = "atop-netatop";
@@ -178,6 +184,7 @@ in
       (netatop true)
       (atopgpu false)
     ];
+    inherit meta;
   };
   atopgpu = makeTest {
     name = "atop-atopgpu";
@@ -197,6 +204,7 @@ in
       (netatop false)
       (atopgpu true)
     ];
+    inherit meta;
   };
   everything = makeTest {
     name = "atop-everything";
@@ -222,5 +230,6 @@ in
       (netatop true)
       (atopgpu true)
     ];
+    inherit meta;
   };
 }
