From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add services.atuin.package option
Date: Sun, 18 Feb 2024 21:54:43 +0000
Message-ID: <289754.rc1493855424@nixpkgs.nixlore.dev>
In-Reply-To: <289754.patch.7427bec3a785@nixpkgs.nixlore.dev>
References: <289754@nixpkgs.nixlore.dev> <289754.patch.7427bec3a785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289754#discussion_r1493855424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -85,7 +87,7 @@ in
>        wantedBy = [ "multi-user.target" ];
>  
>        serviceConfig = {
> -        ExecStart = "${pkgs.atuin}/bin/atuin server start";
> +        ExecStart = "${cfg.package}/bin/atuin server start";

```suggestion
        ExecStart = "${lig.getExe cfg.package} server start";
```
this makes it easier for people overwriting the package to control what binary is started.
