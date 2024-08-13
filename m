From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/miniflux: make admin provisioning optional
Date: Tue, 13 Aug 2024 19:34:01 +0000
Message-ID: <334257.rc1715825796@nixpkgs.nixlore.dev>
In-Reply-To: <334257.patch.f6788b616510@nixpkgs.nixlore.dev>
References: <334257@nixpkgs.nixlore.dev> <334257.patch.f6788b616510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334257#discussion_r1715825796
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -61,11 +62,16 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +    assertions = [
> +      { assertion = cfg.config.CREATE_ADMIN == 0 || cfg.adminCredentialsFile != null;
> +        message = "Admin credentials must be provided if admin creation is enabled.";

Please use the full option name in the message, e.g. `services.miniflux.adminCredentialsFile must be set if services.miniflux.config.CREATE_ADMIN is 0`
