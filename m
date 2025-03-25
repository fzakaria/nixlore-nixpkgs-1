From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xeus-cling: mark as broken on darwin
Date: Tue, 25 Mar 2025 09:41:30 +0000
Message-ID: <393026.patch.2df4826e8c33@nixpkgs.nixlore.dev>
In-Reply-To: <393026@nixpkgs.nixlore.dev>
References: <393026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393026/commits/2df4826e8c33699016a8f39b645add3bf0bb2ed3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jupyter-kernels/xeus-cling/default.nix          | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cling/default.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cling/default.nix
index bffd4c894039..b92bb3ff3ce1 100644
--- a/pkgs/applications/editors/jupyter-kernels/xeus-cling/default.nix
+++ b/pkgs/applications/editors/jupyter-kernels/xeus-cling/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   callPackage,
   cling,
   fetchurl,
@@ -66,6 +67,11 @@ let
     passthru = (oldAttrs.passthru or { }) // {
       unwrapped = xeus-cling-unwrapped;
     };
+
+    meta.badPlatforms = [
+      # fatal error: 'stdlib.h' file not found
+      lib.systems.inspect.patterns.isDarwin
+    ];
   });
 
   mkKernelSpec = std: {
