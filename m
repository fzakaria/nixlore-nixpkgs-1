From: "James Adam" <44219367+therustycrab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] opencanary: add apparmor profile
Date: Sat, 09 Mar 2024 22:05:53 +0000
Message-ID: <294580.patch.66d838591de4@nixpkgs.nixlore.dev>
In-Reply-To: <294580@nixpkgs.nixlore.dev>
References: <294580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294580/commits/66d838591de49a19cb4d5977b79229e6138f13ff
X-GitHub-Login: purefns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/opencanary.nix        |  8 ++++-
 nixos/tests/opencanary.nix                    | 12 +++++++
 pkgs/by-name/op/opencanary/package.nix        | 35 +++++++++++++++++++
 3 files changed, 54 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/opencanary.nix b/nixos/modules/services/networking/opencanary.nix
index 99463f2be828..c80be37a966f 100644
--- a/nixos/modules/services/networking/opencanary.nix
+++ b/nixos/modules/services/networking/opencanary.nix
@@ -16,12 +16,14 @@ let
     mkOption
     mkEnableOption
     mkPackageOption
+    optional
     optionalAttrs
     recursiveUpdate
     stringLength
     types
     ;
 
+  apparmor = config.security.apparmor.enable;
   cfg = config.services.opencanary;
   json = pkgs.formats.json {};
 
@@ -972,7 +974,9 @@ in
       in optionalAttrs (enabled != {}) {
         opencanaryd = {
           description = "OpenCanary daemon";
-          after = [ "networking.target" ];
+          after = [ "networking.target" ]
+            ++ optional (apparmor) "apparmor.service";
+          requires = optional (apparmor) "apparmor.service";
           wantedBy = [ "multi-user.target" ];
 
           serviceConfig = rec {
@@ -1017,6 +1021,8 @@ in
           description = "OpenCanary certificate generation";
           before = [ "opencanaryd.service" ];
           wantedBy = [ "opencanaryd.service" ];
+          after = optional (apparmor) "apparmor.service";
+          requires = optional (apparmor) "apparmor.service";
 
           path = with pkgs; [ openssl ];
           script = let
diff --git a/nixos/tests/opencanary.nix b/nixos/tests/opencanary.nix
index 6a20eb331129..8fce6e4201c2 100644
--- a/nixos/tests/opencanary.nix
+++ b/nixos/tests/opencanary.nix
@@ -45,6 +45,16 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
         };
         openssh.enable = false;
       };
+      security.apparmor = {
+        enable = true;
+        policies."bin.opencanaryd" = {
+          enable = true;
+          enforce = true;
+          profile = ''
+            include ${pkgs.opencanary.apparmor}/bin.opencanaryd
+          '';
+        };
+      };
     };
   };
 
@@ -69,5 +79,7 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
     machine.wait_for_open_port(80)   # http
     machine.wait_for_open_port(443)  # https
     machine.wait_for_open_port(8080) # http proxy
+
+    machine.succeed("aa-status")
   '';
 })
diff --git a/pkgs/by-name/op/opencanary/package.nix b/pkgs/by-name/op/opencanary/package.nix
index 9c0dca399679..9b3902b5dc81 100644
--- a/pkgs/by-name/op/opencanary/package.nix
+++ b/pkgs/by-name/op/opencanary/package.nix
@@ -1,7 +1,12 @@
 {
   lib,
+  apparmorRulesFromClosure,
   bash,
+  coreutils,
   fetchPypi,
+  glibc,
+  iana-etc,
+  locale,
   makeWrapper,
   nixosTests,
   python3,
@@ -60,6 +65,36 @@ python3.pkgs.buildPythonApplication rec {
       --prefix PATH : ${python3}/bin \
       --suffix PATH : ${lib.makeBinPath propagatedBuildInputs} \
       --set NIX_PYTHONPATH "$PYTHONPATH:$out/${python3.sitePackages}"
+
+    # Install apparmor profile
+    mkdir $apparmor
+    cat <<EOF > $apparmor/bin.opencanaryd
+    include <tunables/global>
+    $out/bin/opencanaryd {
+      include <abstractions/base>
+      include <abstractions/bash>
+      include <abstractions/consoles>
+      include <abstractions/python>
+      include "${apparmorRulesFromClosure { name = "opencanaryd"; } ([
+          coreutils glibc iana-etc locale python3
+      ] ++ propagatedBuildInputs)}"
+
+      r    @{PROC}/@{pid}/cgroup,
+      r    @{PROC}/@{pid}/net/dev,
+      r    @{PROC}/@{pid}/net/if_inet6,
+      r    @{PROC}/@{pid}/net/ipv6_route,
+      r    @{PROC}/@{pid}/net/route,
+      ix   ${lib.getExe bash},
+      rix  ${python3.pkgs.twisted}/bin/**,
+      rmix $out/**,
+      rw   /etc/opencanaryd/**,
+      rw   /var/lib/opencanaryd/**,
+      rw   /var/log/opencanaryd/**,
+      owner rw /var/tmp/*,
+      capability net_admin net_bind_service net_raw,
+      network tcp,
+    }
+    EOF
   '';
 
   checkPhase = ''
