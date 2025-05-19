From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/kanidm: pin to v1.6
Date: Mon, 19 May 2025 08:49:04 +0000
Message-ID: <408652.patch.217bc1016ec2@nixpkgs.nixlore.dev>
In-Reply-To: <408652@nixpkgs.nixlore.dev>
References: <408652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408652/commits/217bc1016ec203a4be78ced8aeb1522f0d2956e4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These should really be made versioned, but this gets us _something_
quickly, at least.

(cherry picked from commit bf0aa25e4bc0465571e0ab562a8b8188a7c0d81e)
---
 nixos/tests/kanidm-provisioning.nix | 2 +-
 nixos/tests/kanidm.nix              | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/kanidm-provisioning.nix b/nixos/tests/kanidm-provisioning.nix
index 16e39dba729c..8f0ca0ec0859 100644
--- a/nixos/tests/kanidm-provisioning.nix
+++ b/nixos/tests/kanidm-provisioning.nix
@@ -23,7 +23,7 @@ import ./make-test-python.nix (
       { pkgs, lib, ... }:
       {
         services.kanidm = {
-          package = pkgs.kanidmWithSecretProvisioning;
+          package = pkgs.kanidmWithSecretProvisioning_1_6;
           enableServer = true;
           serverSettings = {
             origin = "https://${serverDomain}";
diff --git a/nixos/tests/kanidm.nix b/nixos/tests/kanidm.nix
index b3b4e0213cbf..69dac0de6865 100644
--- a/nixos/tests/kanidm.nix
+++ b/nixos/tests/kanidm.nix
@@ -26,6 +26,7 @@ import ./make-test-python.nix (
       { pkgs, ... }:
       {
         services.kanidm = {
+          package = pkgs.kanidm_1_6;
           enableServer = true;
           serverSettings = {
             origin = "https://${serverDomain}";
@@ -55,6 +56,7 @@ import ./make-test-python.nix (
       { nodes, ... }:
       {
         services.kanidm = {
+          package = pkgs.kanidm_1_6;
           enableClient = true;
           clientSettings = {
             uri = "https://${serverDomain}";
