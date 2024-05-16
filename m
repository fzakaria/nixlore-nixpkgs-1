From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/loki: Implement configuration verification
Date: Thu, 16 May 2024 20:06:30 +0000
Message-ID: <311999.rc1603969537@nixpkgs.nixlore.dev>
In-Reply-To: <311999.patch.8d7f3c9dbde7@nixpkgs.nixlore.dev>
References: <311999@nixpkgs.nixlore.dev> <311999.patch.8d7f3c9dbde7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311999#discussion_r1603969537
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/loki.nix b/nixos/modules/services/monitoring/loki.nix
> @@ -99,9 +99,16 @@ in {
>          conf = if cfg.configFile == null
>                 then prettyJSON cfg.configuration
>                 else cfg.configFile;
> +        validateConfig = file:
> +        pkgs.runCommand "validate-loki-conf" {
> +          nativeBuildInputs = [ pkgs.grafana-loki ];

This should use `cfg.package` not `pkgs.grafana-loki` :(
