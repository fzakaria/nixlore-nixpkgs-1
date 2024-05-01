From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promtail: check-syntax in preStart
Date: Wed, 01 May 2024 18:59:20 +0000
Message-ID: <308335.rc1586662598@nixpkgs.nixlore.dev>
In-Reply-To: <308335.patch.7666eadc6916@nixpkgs.nixlore.dev>
References: <308335@nixpkgs.nixlore.dev> <308335.patch.7666eadc6916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308335#discussion_r1586662598
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/promtail.nix b/nixos/modules/services/logging/promtail.nix
> @@ -41,6 +41,10 @@ in {
>        wantedBy = [ "multi-user.target" ];
>        stopIfChanged = false;
>  
> +      preStart = ''
> +        ${pkgs.promtail}/bin/promtail -config.file=${prettyJSON cfg.configuration} -check-syntax

Can't we use this instead ?
```suggestion
        ${lib.getExe pkgs.promtail} -config.file=${prettyJSON cfg.configuration} -check-syntax
```
