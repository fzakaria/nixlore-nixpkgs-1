From: "Samuel Martineau" <samuel@smartineau.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/virtualisation/nixos-containers: add systemCallFilter option
Date: Tue, 24 Oct 2023 20:08:13 +0000
Message-ID: <263222.patch.d864ebe8b0de@nixpkgs.nixlore.dev>
In-Reply-To: <263222@nixpkgs.nixlore.dev>
References: <263222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263222/commits/d864ebe8b0de9c554a4039ce14fc933fd9ffafc4
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/modules/virtualisation/nixos-containers.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 70a38b82d5b4..4973f7fab10f 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -173,6 +173,9 @@ let
         ${optionalString (cfg.additionalCapabilities != [])
           ''--capability="${concatStringsSep "," cfg.additionalCapabilities}"''
         } \
+        ${optionalString (cfg.systemCallFilter != [])
+          ''--system-call-filter="${concatStringsSep " " cfg.systemCallFilter}"''
+        } \
         ${optionalString (cfg.tmpfs != [])
           ''--tmpfs=${concatStringsSep " --tmpfs=" cfg.tmpfs}''
         } \
@@ -437,6 +440,7 @@ let
     {
       extraVeths = {};
       additionalCapabilities = [];
+      systemCallFilter = [];
       ephemeral = false;
       timeoutStartSec = "1min";
       allowedDevices = [];
@@ -545,6 +549,16 @@ in
               '';
             };
 
+            systemCallFilter = mkOption {
+              type = types.listOf types.str;
+              default = [];
+              example = [ "add_key" "keyctl" "bpf" ];
+              description = lib.mdDoc ''
+                Set the system call filter for the container. See the
+                {manpage}`systemd-nspawn(1)` man page for more information.
+              '';
+            };
+
             nixpkgs = mkOption {
               type = types.path;
               default = pkgs.path;
