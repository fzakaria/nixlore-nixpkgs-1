From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools: reuse functions
Date: Thu, 05 Jun 2025 12:19:26 +0000
Message-ID: <414221.patch.7f4ec96d98d2@nixpkgs.nixlore.dev>
In-Reply-To: <414221@nixpkgs.nixlore.dev>
References: <414221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414221/commits/7f4ec96d98d2dc1d02f4b1c89bc6e4078c7e03e7
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../images/dockertools.section.md             |  4 ++
 doc/redirects.json                            |  5 ++-
 pkgs/build-support/docker/default.nix         | 44 +++++++++++++++++++
 3 files changed, 52 insertions(+), 1 deletion(-)

diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
index fbb0df85d647..5a99563e36d3 100644
--- a/doc/build-helpers/images/dockertools.section.md
+++ b/doc/build-helpers/images/dockertools.section.md
@@ -1198,6 +1198,10 @@ The locations currently used are:
 - `/etc/ssl/certs/ca-certificates.crt`
 - `/etc/pki/tls/certs/ca-bundle.crt`
 
+### nixConf {#sssec-pkgs-dockerTools-helpers-nixConf}
+
+Helper to bootstrap /etc/nix/nix.conf based on nix language expression.
+
 []{#ssec-pkgs-dockerTools-fakeNss}
 ### fakeNss {#sssec-pkgs-dockerTools-helpers-fakeNss}
 
diff --git a/doc/redirects.json b/doc/redirects.json
index 36f5359d4c07..e8d11664f8a6 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -478,6 +478,9 @@
   "footnote-stdenv-find-inputs-location.__back.0": [
     "index.html#footnote-stdenv-find-inputs-location.__back.0"
   ],
+  "sssec-pkgs-dockerTools-helpers-nixConf": [
+    "index.html#sssec-pkgs-dockerTools-helpers-nixConf"
+  ],
   "tester-shfmt": [
     "index.html#tester-shfmt"
   ],
@@ -3021,7 +3024,7 @@
   "ex-buildGoModule": [
     "index.html#ex-buildGoModule"
   ],
-  "ssec-go-toolchain-versions" : [
+  "ssec-go-toolchain-versions": [
     "index.html#ssec-go-toolchain-versions"
   ],
   "buildGoModule-goModules-override": [
diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 09096dfc78a2..885734731bd5 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -966,6 +966,50 @@ rec {
     ln -s ${bashInteractive}/bin/bash $out/bin/sh
   '';
 
+  # This provides an utility to easily generate a nix conf
+  nixConf = (
+    conf:
+    let
+      # Use this config as starting point
+      defaultConf = {
+        sandbox = false;
+        trusted-public-keys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
+      };
+
+      nixConfContents =
+        (lib.concatStringsSep "\n" (
+          lib.mapAttrsToList (
+            n: v:
+            let
+              vStr =
+                if builtins.isList v then
+                  lib.concatStringsSep " " v
+                else if true == v then
+                  "true"
+                else if false == v then
+                  "false"
+                else
+                  (builtins.toString v);
+            in
+            "${n} = ${vStr}"
+          ) (defaultConf // conf)
+        ))
+        + "\n";
+    in
+    runCommand "nix-conf"
+      {
+        inherit nixConfContents;
+
+        passAsFile = [
+          "nixConfContents"
+        ];
+      }
+      ''
+        mkdir -p $out/etc/nix
+        cat $nixConfContentsPath > $out/etc/nix/nix.conf
+      ''
+  );
+
   # This provides the ca bundle in common locations
   caCertificates = runCommand "ca-certificates" { } ''
     mkdir -p $out/etc/ssl/certs $out/etc/pki/tls/certs
