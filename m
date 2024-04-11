From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Thu, 11 Apr 2024 19:18:27 +0000
Message-ID: <287611.rc1561532389@nixpkgs.nixlore.dev>
In-Reply-To: <287611.rc1493338503@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev> <287611.rc1493338503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#discussion_r1561532389
X-GitHub-Login: h7x4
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

Done! Sorry for the holdup
