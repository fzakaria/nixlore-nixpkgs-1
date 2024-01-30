From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pretalx: init 2023.1.3
Date: Tue, 30 Jan 2024 16:26:33 +0000
Message-ID: <280821.rc1471552572@nixpkgs.nixlore.dev>
In-Reply-To: <280821.rc1470325401@nixpkgs.nixlore.dev>
References: <280821@nixpkgs.nixlore.dev> <280821.rc1470325401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280821#discussion_r1471552572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
> @@ -0,0 +1,414 @@
> [...]
> +
> +    services = {
> +      nginx = lib.mkIf cfg.nginx.enable {
> +        enable = true;
> +        recommendedGzipSettings = lib.mkDefault true;
> +        recommendedOptimisation = lib.mkDefault true;
> +        recommendedProxySettings = lib.mkDefault true;
> +        recommendedTlsSettings = lib.mkDefault true;

This option only exists globally, so we can't set it local.
