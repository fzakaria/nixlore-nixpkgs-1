From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: split between server roles and make them activatable separately
Date: Thu, 13 Feb 2025 23:11:13 +0000
Message-ID: <337364.rc1955334685@nixpkgs.nixlore.dev>
In-Reply-To: <337364.patch.2e132e5ea7ad@nixpkgs.nixlore.dev>
References: <337364@nixpkgs.nixlore.dev> <337364.patch.2e132e5ea7ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337364#discussion_r1955334685
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/kerberos/heimdal.nix b/nixos/modules/services/system/kerberos/heimdal.nix
> @@ -66,7 +66,7 @@ in
>          };
>        });
>  
> -    systemd.services.kadmind = {
> +    systemd.services.kadmind = lib.mkIf cfg.roles.administrationServer {

```suggestion
    systemd.services.kadmind = {
      enable = cfg.roles.administrationServer;
```

Genearlly I prefer these since it means the unit is always there in the configuration data in case you want to reference it. It doesn't make a difference in the built system.

Though, both varaints are used in nixpkgs so it doesn't really matter.
