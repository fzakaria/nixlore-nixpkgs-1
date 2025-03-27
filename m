From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teleport: make teleport_17 default version
Date: Thu, 27 Mar 2025 12:41:42 +0000
Message-ID: <393709.patch.298233253d6f@nixpkgs.nixlore.dev>
In-Reply-To: <393709@nixpkgs.nixlore.dev>
References: <393709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393709/commits/298233253d6ff5454d719201cae519a35b4e91d7
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/teleport/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
index afa1a4b757b3..2a222f58aa9f 100644
--- a/pkgs/servers/teleport/default.nix
+++ b/pkgs/servers/teleport/default.nix
@@ -23,7 +23,6 @@ let
         buildGoModule = buildGo123Module;
       }
     );
-    teleport = teleport_16;
     teleport_17 = import ./17 (
       args
       // {
@@ -31,6 +30,7 @@ let
         buildGoModule = buildGo123Module;
       }
     );
+    teleport = teleport_17;
   };
   # Ensure the following callPackages invocation includes everything 'generic' needs.
   f' = lib.setFunctionArgs f (builtins.functionArgs (import ./generic.nix));
