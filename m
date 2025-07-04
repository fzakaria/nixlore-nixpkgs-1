From: "Lily Ballard" <lily@ballards.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/tor: add missing option documentation
Date: Fri, 04 Jul 2025 03:54:56 +0000
Message-ID: <422272.patch.b18d7a308955@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272/commits/b18d7a308955f9a369f1f186308643f165e72fcc
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/tor.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 1c2cc65862e6..b8652f67b0f2 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -91,6 +91,9 @@ let
         (enum [ "auto" ])
       ]);
     default = null;
+    description = ''
+      Port number or "auto".
+    '';
   };
   optionPorts =
     optionName:
@@ -114,6 +117,7 @@ let
             SessionGroup = lib.mkOption {
               type = nullOr int;
               default = null;
+              description = descriptionGeneric "SocksPort";
             };
           }
           // lib.genAttrs isolateFlags (
@@ -121,6 +125,7 @@ let
             lib.mkOption {
               type = types.bool;
               default = false;
+              description = descriptionGeneric "SocksPort";
             }
           );
           config = {
@@ -183,6 +188,7 @@ let
             SessionGroup = lib.mkOption {
               type = nullOr int;
               default = null;
+              description = descriptionGeneric "SocksPort";
             };
           }
           // lib.genAttrs flags (
@@ -190,6 +196,7 @@ let
             lib.mkOption {
               type = types.bool;
               default = false;
+              description = descriptionGeneric "SocksPort";
             }
           );
           config = lib.mkIf doConfig {
@@ -204,6 +211,7 @@ let
   optionFlags = lib.mkOption {
     type = with lib.types; listOf str;
     default = [ ];
+    internal = true;
   };
   optionORPort =
     optionName:
@@ -239,6 +247,7 @@ let
                   lib.mkOption {
                     type = types.bool;
                     default = false;
+                    description = descriptionGeneric "ORPort";
                   }
                 );
                 config = {
@@ -727,7 +736,9 @@ in
                         { ... }:
                         {
                           options = {
-                            port = optionPort;
+                            port = optionPort // {
+                              description = "Virtual port number.";
+                            };
                             target = lib.mkOption {
                               default = null;
                               type = nullOr (
@@ -737,11 +748,14 @@ in
                                     options = {
                                       unix = optionUnix;
                                       addr = optionAddress;
-                                      port = optionPort;
+                                      port = optionPort // {
+                                        description = "Port number."; # we shouldn't accept auto here
+                                      };
                                     };
                                   }
                                 )
                               );
+                              description = descriptionGeneric "HiddenServicePort";
                             };
                           };
                         }
@@ -924,6 +938,7 @@ in
                         lib.mkOption {
                           type = types.bool;
                           default = false;
+                          description = descriptionGeneric "ControlPort";
                         }
                       );
                       config = {
