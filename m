From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: init at 5.0.0
Date: Thu, 21 Mar 2024 08:03:35 +0000
Message-ID: <296679.rc1533393557@nixpkgs.nixlore.dev>
In-Reply-To: <296679.patch.427bf67bed80@nixpkgs.nixlore.dev>
References: <296679@nixpkgs.nixlore.dev> <296679.patch.427bf67bed80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296679#discussion_r1533393557
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
> @@ -0,0 +1,114 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.ocis = {
> +      description = "ownCloud Infinite Scale Stack";
> +      wantedBy = [ "multi-user.target" ];
> +      environment = {
> +        PROXY_HTTP_ADDR = "${cfg.settings.address}:${toString cfg.settings.port}";
> +        OCIS_INSECURE = "false";
> +        OCIS_LOG_LEVEL = "error";

These should be overrideable by the user's settings.
