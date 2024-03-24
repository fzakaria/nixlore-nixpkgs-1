From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/podgrab: add user/group/dataDirectory options
Date: Sun, 24 Mar 2024 14:06:50 +0000
Message-ID: <297805.rc1536824928@nixpkgs.nixlore.dev>
In-Reply-To: <297805.patch.65251f102d3f@nixpkgs.nixlore.dev>
References: <297805@nixpkgs.nixlore.dev> <297805.patch.65251f102d3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297805#discussion_r1536824928
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/podgrab.nix b/nixos/modules/services/misc/podgrab.nix
> @@ -22,28 +24,59 @@ in
> [...]
> +      ${cfg.dataDirectory}.d = { inherit (cfg) user group; };
> +    };
> +
>      systemd.services.podgrab = {
>        description = "Podgrab podcast manager";
>        wantedBy = [ "multi-user.target" ];
>        environment = {
>          CONFIG = "/var/lib/podgrab/config";

```suggestion
        CONFIG = "${stateDir}/config";
```
