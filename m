From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Sun, 11 Feb 2024 15:15:56 +0000
Message-ID: <287611.rc1485613148@nixpkgs.nixlore.dev>
In-Reply-To: <287611.patch.195d155a1c43@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev> <287611.patch.195d155a1c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#discussion_r1485613148
X-GitHub-Login: dblsaiko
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

Can we use StateDirectory in the service here?
