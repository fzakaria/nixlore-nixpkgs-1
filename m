From: "deng232" <deng232@purdue.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/29] all typo passed
Date: Sat, 14 Jun 2025 02:01:04 +0000
Message-ID: <416571.patch.f431ed33c660@nixpkgs.nixlore.dev>
In-Reply-To: <416571@nixpkgs.nixlore.dev>
References: <416571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416571/commits/f431ed33c660cb90a4e2c19293b319feed08e95b
X-GitHub-Login: deng232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/proxy-ns.nix  |  4 +++-
 pkgs/by-name/pr/proxy-ns/default.nix          | 24 -------------------
 pkgs/by-name/pr/proxy-ns/package.nix          | 24 +++++++++++++++++++
 3 files changed, 27 insertions(+), 25 deletions(-)
 delete mode 100644 pkgs/by-name/pr/proxy-ns/default.nix
 create mode 100644 pkgs/by-name/pr/proxy-ns/package.nix

diff --git a/nixos/modules/services/networking/proxy-ns.nix b/nixos/modules/services/networking/proxy-ns.nix
index 8dd9c27b827f..93af312aad09 100644
--- a/nixos/modules/services/networking/proxy-ns.nix
+++ b/nixos/modules/services/networking/proxy-ns.nix
@@ -24,12 +24,14 @@ in
   options.services.proxy-ns = {
     enable = lib.mkEnableOption "proxy-ns";
     config = lib.mkOption { type = lib.type.path; };
-    package = lib.mkPackageOption pkgs "proxy-ns";
+    package = lib.mkPackageOption pkgs "proxy-ns" {};
   };
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [cfg.package];
     security.wrappers.proxy-ns = {
       source = "${cfg.package}/bin/proxy-ns";
+      owner = "root";
+      group = "root";
       capabilities = "cap_net_bind_service,cap_fowner,cap_chown,cap_sys_chroot,cap_sys_admin,cap_net_admin=ep";
     };
   };
diff --git a/pkgs/by-name/pr/proxy-ns/default.nix b/pkgs/by-name/pr/proxy-ns/default.nix
deleted file mode 100644
index 027178dbd06b..000000000000
--- a/pkgs/by-name/pr/proxy-ns/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-#https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/build-support/go/module.nix
-{ buildGoModule, fetchFromGitHub, }:
-let
-  proxyns = buildGoModule rec {
-    name = "proxy-ns";
-    version = "2.2.2";
-    vendorHash = null;
-    src = fetchFromGitHub {
-      owner = "OkamiW";
-      repo = name;
-      rev = "v${version}";
-      hash = "";
-    };
-    ldflags = [ "-s" "-w" "-X main.SysConfDir=${placeholder "out"}" ];
-    GOFLAGS = [
-      "-buildvcs=false"
-      #"-trimpath" added by default by buildGoModule
-    ];
-    postInstall = ''
-      mkdir -p $out/etc/proxy-ns
-      '';
-  };
-in
-proxyns
diff --git a/pkgs/by-name/pr/proxy-ns/package.nix b/pkgs/by-name/pr/proxy-ns/package.nix
new file mode 100644
index 000000000000..e732a94bdf49
--- /dev/null
+++ b/pkgs/by-name/pr/proxy-ns/package.nix
@@ -0,0 +1,24 @@
+#https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/build-support/go/module.nix
+{ buildGoModule, fetchFromGitHub, }:
+let
+  proxyns = buildGoModule rec {
+    name = "proxy-ns";
+    version = "2.2.2";
+    vendorHash = null;
+    src = fetchFromGitHub {
+      owner = "OkamiW";
+      repo = name;
+      rev = "v${version}";
+      hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
+    };
+    ldflags = [ "-s" "-w" "-X main.SysConfDir=${placeholder "out"}" ];
+    GOFLAGS = [
+      "-buildvcs=false"
+      #"-trimpath" added by default by buildGoModule
+    ];
+    postInstall = ''
+      mkdir -p $out/etc/proxy-ns
+      '';
+  };
+in
+proxyns
