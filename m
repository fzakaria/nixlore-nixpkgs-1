From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initrd verify stage 2
Date: Fri, 15 Dec 2023 07:32:09 +0000
Message-ID: <273593.rc1427644045@nixpkgs.nixlore.dev>
In-Reply-To: <273593.patch.1283a7878850@nixpkgs.nixlore.dev>
References: <273593@nixpkgs.nixlore.dev> <273593.patch.1283a7878850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273593#discussion_r1427644045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -398,6 +419,9 @@ in {
>            ManagerEnvironment=${lib.concatStringsSep " " (lib.mapAttrsToList (n: v: "${n}=${lib.escapeShellArg v}") cfg.managerEnvironment)}
>          '';
>  
> +        # Make the system closure available as an environment variable.
> +        "/etc/systemd/system-environment-generators/nixos-environment-generator".source = "${envGenerator}/bin/nixos-environment-generator";

```suggestion
        "/etc/systemd/system-environment-generators/nixos-environment-generator".source = lib.getExe envGenerator;
```
TIL that meta.mainProgram is prefilled for writeShellScriptBin
