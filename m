From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scrutiny-collector: init at 0.7.2
Date: Wed, 14 Feb 2024 04:06:06 +0000
Message-ID: <287582.rc1488858726@nixpkgs.nixlore.dev>
In-Reply-To: <287582.patch.14f82f081fba@nixpkgs.nixlore.dev>
References: <287582@nixpkgs.nixlore.dev> <287582.patch.14f82f081fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287582#discussion_r1488858726
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny-collector.nix b/nixos/modules/services/monitoring/scrutiny-collector.nix
> @@ -0,0 +1,141 @@
> [...]
> +let
> +  inherit (lib) mkEnableOption mkIf mkOption mkPackageOption types mdDoc;
> +
> +  cfg = config.services.scrutiny-collector;
> +in
> +{
> +  options.services.scrutiny-collector = {
> +    enable = mkEnableOption (mdDoc "scrutiny-collector");

```suggestion
    enable = mkEnableOption "scrutiny-collector";
```
`lib.mdDoc` is now just an alias and can be safely removed everywhere.
see https://github.com/NixOS/nixpkgs/commit/d36f950d405369abca5144b14a201bc25c4a080a and https://github.com/NixOS/nixpkgs/pull/237557
