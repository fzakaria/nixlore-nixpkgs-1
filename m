From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openafsServer: give users the possibility of specifying privileged administrators declaratively
Date: Sun, 25 Aug 2024 02:57:01 +0000
Message-ID: <336793.rc1730200151@nixpkgs.nixlore.dev>
In-Reply-To: <336793.patch.1244dd08a938@nixpkgs.nixlore.dev>
References: <336793@nixpkgs.nixlore.dev> <336793.patch.1244dd08a938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336793#discussion_r1730200151
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs/server.nix b/nixos/modules/services/network-filesystems/openafs/server.nix
> @@ -303,9 +324,18 @@ in {
> [...]
> +        '' + lib.optionalString (cfg.privilegedAdministrators != null) ''
> +          rm -f /etc/openafs/server/UserList
>          '';
>          serviceConfig = {
>            ExecStart = "${openafsBin}/bin/bosserver -nofork";
> +          ExecStartPost = mkIf (cfg.privilegedAdministrators != null)
> +            (pkgs.writeShellScript "openafs-admin-init" ''
> +               for admin in ${lib.concatStringsSep " " cfg.privilegedAdministrators}

```suggestion
               for admin in ${lib.escapeShellArgs cfg.privilegedAdministrators}
```

Simpler and more correct.
