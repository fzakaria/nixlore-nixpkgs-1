From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Wed, 24 Apr 2024 15:37:23 +0000
Message-ID: <306457.rc1578103576@nixpkgs.nixlore.dev>
In-Reply-To: <306457.patch.3069a99eaa02@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev> <306457.patch.3069a99eaa02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#discussion_r1578103576
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -322,6 +322,12 @@ in
>                  description = "Disable external SSH feature.";
>                };
>  
> +              START_SSH_SERVER = mkOption {
> +                type = types.bool;
> +                default = false;
> +                description = "When enabled, use the built-in SSH server.";
> +              };

I hesitate whether we need that option right now.
`services.forgejo.settings` is already a free-form option, so we technically don't need it.

The only benefit would be self-documentation. Making users aware that one does not have to use the hosts' openssh server.

What is your rationale behind adding it? :)

For the integrated SSH server to be able to bind to port < 1024, we need to add a few lines to `systemd.services.forgejo.serviceConfig`.

Namely:
```diff
diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
index babed2d5acd4..c8aada68e4a5 100644
--- a/nixos/modules/services/misc/forgejo.nix
+++ b/nixos/modules/services/misc/forgejo.nix
@@ -616,6 +616,10 @@ in
         # System Call Filtering
         SystemCallArchitectures = "native";
         SystemCallFilter = [ "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @setuid" "setrlimit" ];
+      } // lib.optionalAttrs (cfg.settings.server.SSH_PORT < 1024) {
+        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
+        CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
+        PrivateUsers = false;
       };
 
       environment = {
```
