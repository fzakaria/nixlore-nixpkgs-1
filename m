From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos.jackett: Listen on localhost by default and add some options
Date: Sun, 19 May 2024 16:42:31 +0000
Message-ID: <304540.rc1606066423@nixpkgs.nixlore.dev>
In-Reply-To: <304540.patch.dd8e476efe80@nixpkgs.nixlore.dev>
References: <304540@nixpkgs.nixlore.dev> <304540.patch.dd8e476efe80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304540#discussion_r1606066423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jackett.nix b/nixos/modules/services/misc/jackett.nix
> @@ -53,13 +80,19 @@ in
>          Type = "simple";
>          User = cfg.user;
>          Group = cfg.group;
> -        ExecStart = "${cfg.package}/bin/Jackett --NoUpdates --DataFolder '${cfg.dataDir}'";
> +        ExecStart = lib.escapeShellArgs ([
> +          "${cfg.package}/bin/Jackett"

```suggestion
          lib.getExe cfg.package
```
