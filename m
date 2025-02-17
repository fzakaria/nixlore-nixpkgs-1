From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victorialogs: init module
Date: Mon, 17 Feb 2025 11:22:45 +0000
Message-ID: <376834.rc1958065958@nixpkgs.nixlore.dev>
In-Reply-To: <376834.rc1957050969@nixpkgs.nixlore.dev>
References: <376834@nixpkgs.nixlore.dev> <376834.rc1957050969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376834#discussion_r1958065958
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victorialogs.nix b/nixos/modules/services/databases/victorialogs.nix
> @@ -0,0 +1,114 @@
> [...]
> +  ] ++ cfg.extraOptions;
> +in
> +{
> +  options.services.victorialogs = {
> +    enable = mkEnableOption "VictoriaLogs is an open source user-friendly database for logs from VictoriaMetrics";
> +    package = mkPackageOption pkgs "victoriametrics" { };
> +    listenAddress = lib.mkOption {
> +      default = "127.0.0.1:9428";

Yeah you're right, consistent is better.
