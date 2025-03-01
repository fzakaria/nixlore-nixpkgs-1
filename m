From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgscv: init package + module
Date: Sat, 01 Mar 2025 22:02:40 +0000
Message-ID: <386064.rc1976498421@nixpkgs.nixlore.dev>
In-Reply-To: <386064.patch.80b437dfa720@nixpkgs.nixlore.dev>
References: <386064@nixpkgs.nixlore.dev> <386064.patch.80b437dfa720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386064#discussion_r1976498421
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/pgscv.nix b/nixos/modules/services/monitoring/pgscv.nix
> @@ -0,0 +1,67 @@
> [...]
> +  cfg = config.services.pgscv;
> +
> +  settingsFormat = pkgs.formats.yaml { };
> +  configFile = settingsFormat.generate "config.yaml" cfg.settings;
> +in
> +{
> +  options.services.pgscv = {
> +    enable = mkEnableOption "pgSCV, a PostgreSQL ecosystem metrics collector";

```suggestion
    enable = mkEnableOption "pgSCV, a PostgreSQL ecosystem metrics collector";
    
    package = mkPackageOption pkgs "pgscv" { };
```

It's best practice to expose the package used to allow for a clear approach for overwrites w/o overlays.
