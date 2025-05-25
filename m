From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] dovecot_exporter: add for dovecot 2.4
Date: Sun, 25 May 2025 20:12:36 +0000
Message-ID: <410912.patch.cdfecf59dfd6@nixpkgs.nixlore.dev>
In-Reply-To: <410912@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912/commits/cdfecf59dfd6791abd747d345f47ea3cc6c969e4
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dovecot/2_3.nix              |  2 +
 pkgs/by-name/do/dovecot/package.nix          |  3 +-
 pkgs/by-name/do/dovecot_exporter/2_3.nix     |  7 ++++
 pkgs/by-name/do/dovecot_exporter/generic.nix | 44 ++++++++++++++++++++
 pkgs/by-name/do/dovecot_exporter/package.nix | 42 ++-----------------
 pkgs/top-level/all-packages.nix              |  3 ++
 6 files changed, 62 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/do/dovecot_exporter/2_3.nix
 create mode 100644 pkgs/by-name/do/dovecot_exporter/generic.nix

diff --git a/pkgs/by-name/do/dovecot/2_3.nix b/pkgs/by-name/do/dovecot/2_3.nix
index 5988a7b66f14..db62ce068848 100644
--- a/pkgs/by-name/do/dovecot/2_3.nix
+++ b/pkgs/by-name/do/dovecot/2_3.nix
@@ -2,6 +2,7 @@
   callPackage,
   fetchpatch,
   dovecot_pigeonhole_2_3,
+  dovecot_exporter_2_3,
 }:
 callPackage ./generic.nix { } {
   version = "2.3.21.1";
@@ -22,4 +23,5 @@ callPackage ./generic.nix { } {
   ];
 
   dovecot_pigeonhole = dovecot_pigeonhole_2_3;
+  dovecot_exporter = dovecot_exporter_2_3;
 }
diff --git a/pkgs/by-name/do/dovecot/package.nix b/pkgs/by-name/do/dovecot/package.nix
index 22706eaba829..1abc29666250 100644
--- a/pkgs/by-name/do/dovecot/package.nix
+++ b/pkgs/by-name/do/dovecot/package.nix
@@ -1,6 +1,7 @@
 {
   callPackage,
   dovecot_pigeonhole,
+  dovecot_exporter,
 }:
 callPackage ./generic.nix { } {
   version = "2.4.2";
@@ -10,5 +11,5 @@ callPackage ./generic.nix { } {
     ./load-extended-modules.patch
   ];
 
-  inherit dovecot_pigeonhole;
+  inherit dovecot_pigeonhole dovecot_exporter;
 }
diff --git a/pkgs/by-name/do/dovecot_exporter/2_3.nix b/pkgs/by-name/do/dovecot_exporter/2_3.nix
new file mode 100644
index 000000000000..075eeeb9396f
--- /dev/null
+++ b/pkgs/by-name/do/dovecot_exporter/2_3.nix
@@ -0,0 +1,7 @@
+{
+  callPackage,
+  dovecot_2_3,
+}:
+callPackage ./generic.nix { } {
+  dovecot = dovecot_2_3;
+}
diff --git a/pkgs/by-name/do/dovecot_exporter/generic.nix b/pkgs/by-name/do/dovecot_exporter/generic.nix
new file mode 100644
index 000000000000..39e49001b90b
--- /dev/null
+++ b/pkgs/by-name/do/dovecot_exporter/generic.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchpatch,
+  nixosTests,
+}:
+{
+  dovecot,
+}:
+buildGoModule {
+  pname = "dovecot_exporter";
+  version = "0.1.3-unstable-2019-07-19";
+
+  src = fetchFromGitHub {
+    owner = "kumina";
+    repo = "dovecot_exporter";
+    rev = "7ef79118ba619ff078594837377189477a4d059f";
+    hash = "sha256-qJbIBSfHYgFztuivuNjleDa+Bx0KC4OklCh3IvK2XFI=";
+  };
+
+  vendorHash = "sha256-+B8sROL1h6ElBfAUBT286yJF9m9zoRvMOrf0z2SVCj0=";
+
+  patches = [
+    # Migrate the project to Go modules
+    # https://github.com/kumina/dovecot_exporter/pull/23
+    (fetchpatch {
+      url = "https://github.com/kumina/dovecot_exporter/commit/b5184dd99cf8c79facf20cea281828d302327665.patch";
+      hash = "sha256-OcdI1fJ/wumDI/wk5PQVot9+Gw/PnsiwgJY7dcRyEsc=";
+    })
+  ];
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) dovecot; };
+
+  meta = {
+    description = "Prometheus metrics exporter for Dovecot";
+    homepage = "https://github.com/kumina/dovecot_exporter";
+    mainProgram = "dovecot_exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      globin
+    ];
+  };
+}
diff --git a/pkgs/by-name/do/dovecot_exporter/package.nix b/pkgs/by-name/do/dovecot_exporter/package.nix
index a4528f400e47..8c57bde291e5 100644
--- a/pkgs/by-name/do/dovecot_exporter/package.nix
+++ b/pkgs/by-name/do/dovecot_exporter/package.nix
@@ -1,41 +1,7 @@
 {
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  fetchpatch,
-  nixosTests,
+  callPackage,
+  dovecot,
 }:
-buildGoModule rec {
-  pname = "dovecot_exporter";
-  version = "0.1.3-unstable-2019-07-19";
-
-  src = fetchFromGitHub {
-    owner = "kumina";
-    repo = "dovecot_exporter";
-    rev = "7ef79118ba619ff078594837377189477a4d059f";
-    hash = "sha256-qJbIBSfHYgFztuivuNjleDa+Bx0KC4OklCh3IvK2XFI=";
-  };
-
-  vendorHash = "sha256-+B8sROL1h6ElBfAUBT286yJF9m9zoRvMOrf0z2SVCj0=";
-
-  patches = [
-    # Migrate the project to Go modules
-    # https://github.com/kumina/dovecot_exporter/pull/23
-    (fetchpatch {
-      url = "https://github.com/kumina/dovecot_exporter/commit/b5184dd99cf8c79facf20cea281828d302327665.patch";
-      hash = "sha256-OcdI1fJ/wumDI/wk5PQVot9+Gw/PnsiwgJY7dcRyEsc=";
-    })
-  ];
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) dovecot; };
-
-  meta = {
-    inherit (src.meta) homepage;
-    description = "Prometheus metrics exporter for Dovecot";
-    mainProgram = "dovecot_exporter";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      globin
-    ];
-  };
+callPackage ./generic.nix { } {
+  inherit dovecot;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a907a19e30a..f5dfb25bd8b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8982,6 +8982,9 @@ with pkgs;
   dovecot_pigeonhole_2_3 = callPackage ../by-name/do/dovecot_pigeonhole/2_3.nix { };
   dovecot_pigeonhole_2_4 = callPackage ../by-name/do/dovecot_pigeonhole/package.nix { };
 
+  dovecot_exporter_2_3 = callPackage ../by-name/do/dovecot_exporter/2_3.nix { };
+  dovecot_exporter_2_4 = callPackage ../by-name/do/dovecot_exporter/package.nix { };
+
   prosody = callPackage ../servers/xmpp/prosody {
     withExtraLibs = [ ];
     withExtraLuaPackages = _: [ ];
