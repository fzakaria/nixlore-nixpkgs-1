From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Sat, 17 Feb 2024 13:38:29 +0000
Message-ID: <287611.rc1493338503@nixpkgs.nixlore.dev>
In-Reply-To: <287611.patch.195d155a1c43@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev> <287611.patch.195d155a1c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#discussion_r1493338503
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/krb5/default.nix b/nixos/modules/security/krb5/default.nix
> @@ -77,8 +77,18 @@ in {
>      };
>    };
>  
> -  config = mkIf cfg.enable {
> -    environment = {
> +  config = {
> +    assertions = mkIf (cfg.enable || config.services.kerberos_server.enable) [{
> +      assertion = lib.elem (cfg.passtru.implementation or "") [ "krb5" "heimdal" ];

```suggestion
      assertion = lib.elem (cfg.passthru.implementation or "") [ "krb5" "heimdal" ];
```
