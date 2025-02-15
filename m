From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victorialogs: init module
Date: Sat, 15 Feb 2025 06:19:01 +0000
Message-ID: <376834.rc1957050969@nixpkgs.nixlore.dev>
In-Reply-To: <376834.patch.a3827a595e3f@nixpkgs.nixlore.dev>
References: <376834@nixpkgs.nixlore.dev> <376834.patch.a3827a595e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376834#discussion_r1957050969
X-GitHub-Login: getchoo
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

Any reason to include 127.0.0.1 in this? The victoriametrics module uses the :<port> syntax

I don't have a preference either way, but it would be good to keep it consistent
