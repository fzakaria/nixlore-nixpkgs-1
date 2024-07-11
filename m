From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Thu, 11 Jul 2024 21:19:47 +0000
Message-ID: <326372.rc1674706461@nixpkgs.nixlore.dev>
In-Reply-To: <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1674706461
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -0,0 +1,224 @@
> [...]
> +          fontDirectories = [ pkgs.liberation_ttf_v2 ] ++ cfg.extraFonts;
> +        };
> +      };
> +      serviceConfig =
> +        {
> +          Type = "simple";
> +          DynamicUser = true;
> +          ExecStart = "${lib.getExe cfg.package} ${lib.escapeShellArgs args}";

some permission hardening would be nice here. these may or may not work, but as you're using DynamicUser they *probably* do

```suggestion
          ExecStart = "${lib.getExe cfg.package} ${lib.escapeShellArgs args}";
          
          # hardening options
          PrivateDevices = true;
          PrivateIPC = true;
          PrivateUsers = true;
 
          ProtectClock = true;
          ProtectControlGroups = true;
          ProtectHome = true;
          ProtectHostname = true;
          ProtectKernelLogs = true;
          ProtectKernelModules = true;
          ProtectKernelTunables = true;
          ProtectProc = "invisible";
          ProcSubset = "pid";
          
          RestrictAddressFamilies = [
            "AF_UNIX"
            "AF_INET"
            "AF_INET6"
            "AF_NETLINK"
          ];
          RestrictNamespaces = true;
          RestrictRealtime = true;
          
          LockPersonality = true;
          MemoryDenyWriteExecute = true;
          
          SystemCallFilter = [
            "@system-service"
            "~@resources"
            "~@privileged"
          ];
          SystemCallArchitectures = "native";
 
          UMask=0077
```
