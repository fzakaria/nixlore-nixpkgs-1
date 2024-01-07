From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-server: init module
Date: Sun, 07 Jan 2024 17:49:21 +0000
Message-ID: <272501.rc1444046042@nixpkgs.nixlore.dev>
In-Reply-To: <272501.rc1417926363@nixpkgs.nixlore.dev>
References: <272501@nixpkgs.nixlore.dev> <272501.rc1417926363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272501#discussion_r1444046042
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/rustdesk-server.nix b/nixos/modules/services/monitoring/rustdesk-server.nix
> @@ -0,0 +1,96 @@
> [...]
> +    };
> +  in lib.mkIf cfg.enable {
> +    users.users.rustdesk = {
> +      description = "System user for RustDesk";
> +      isSystemUser = true;
> +      group = "rustdesk";
> +    };
> +    users.groups.rustdesk = {};

I'm unfortunately unable to test this right now due to missing hardware. Is someone able to test this patch?
```diff
diff --git a/nixos/modules/services/monitoring/rustdesk-server.nix b/nixos/modules/services/monitoring/rustdesk-server.nix
index a4d85be3caec..885fb608af99 100644
--- a/nixos/modules/services/monitoring/rustdesk-server.nix
+++ b/nixos/modules/services/monitoring/rustdesk-server.nix
@@ -35,15 +35,16 @@ in {
         Slice = "system-rustdesk.slice";
         User  = "rustdesk";
         Group = "rustdesk";
+        DynamicUser = "yes";
         Environment = [];
         WorkingDirectory = "/var/lib/rustdesk";
         StateDirectory   = "rustdesk";
         StateDirectoryMode = "0750";
         LockPersonality = true;
-        NoNewPrivileges = true;
+        # NoNewPrivileges = true; # implied by DynamicUser
         PrivateDevices = true;
         PrivateMounts = true;
-        PrivateTmp = true;
+        # PrivateTmp = true; # implied by DynamicUser
         PrivateUsers = true;
         ProtectClock = true;
         ProtectControlGroups = true;
@@ -53,10 +54,10 @@ in {
         ProtectKernelModules = true;
         ProtectKernelTunables = true;
         ProtectProc = "invisible";
-        ProtectSystem = "strict";
-        RemoveIPC = true;
+        # ProtectSystem = "strict"; # implied by DynamicUser
+        # RemoveIPC = true; # implied by DynamicUser
         RestrictNamespaces = true;
-        RestrictSUIDSGID = true;
+        # RestrictSUIDSGID = true; # implied by DynamicUser
       };
     };
   in lib.mkIf cfg.enable {
```
