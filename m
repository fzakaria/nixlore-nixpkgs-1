From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Mon, 12 Feb 2024 16:57:32 +0000
Message-ID: <287611.rc1486492590@nixpkgs.nixlore.dev>
In-Reply-To: <287611.rc1485613148@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev> <287611.rc1485613148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#discussion_r1486492590
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/kerberos/heimdal.nix b/nixos/modules/services/system/kerberos/heimdal.nix
> @@ -1,68 +1,82 @@
> [...]
>  in
>  
>  {
> -  # No documentation about correct triggers, so guessing at them.
> +  config = lib.mkIf (cfg.enable && package.pname == "heimdal") {
> +    environment.etc."heimdal-kdc/kdc.conf".source = kdcConfFile;
> +
> +    systemd.tmpfiles.settings."10-heimdal".${stateDir}.d = {

I suppose so, since it's not been directly configurable before.
