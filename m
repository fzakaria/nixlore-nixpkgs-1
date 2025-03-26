From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Add environment to modular service processes
Date: Wed, 26 Mar 2025 09:32:35 +0000
Message-ID: <393345.patch.712b6d5c24a0@nixpkgs.nixlore.dev>
In-Reply-To: <393345@nixpkgs.nixlore.dev>
References: <393345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393345/commits/712b6d5c24a0ed8a15ed1c10b62d616959ba9a70
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/service/portable/service.nix | 7 +++++++
 nixos/modules/system/service/systemd/service.nix  | 1 +
 2 files changed, 8 insertions(+)

diff --git a/nixos/modules/system/service/portable/service.nix b/nixos/modules/system/service/portable/service.nix
index d000398b8a6a..cbdefd0c2f98 100644
--- a/nixos/modules/system/service/portable/service.nix
+++ b/nixos/modules/system/service/portable/service.nix
@@ -58,6 +58,13 @@ in
         '';
         default = [ ];
       };
+      environment = lib.mkOption {
+        type = types.attrsOf types.str;
+        description = ''
+          Environment variables to set for the process.
+        '';
+        default = { };
+      };
     };
   };
 }
diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
index bf5473e04caf..3cb77b841f2c 100644
--- a/nixos/modules/system/service/systemd/service.nix
+++ b/nixos/modules/system/service/systemd/service.nix
@@ -63,6 +63,7 @@ in
         ExecStart = [
           (lib.escapeShellArgs ([ config.process.executable ] ++ config.process.args))
         ];
+        Environment = lib.mapAttrsToList (n: v: "${n}=${lib.escapeShellArg v}") config.process.environment;
       };
     };
   };
