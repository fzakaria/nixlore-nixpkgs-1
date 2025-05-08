From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 11.6.0+security-01 -> 12.0.0
Date: Thu, 08 May 2025 18:59:13 +0000
Message-ID: <404897.rc2080305023@nixpkgs.nixlore.dev>
In-Reply-To: <404897.rc2077449031@nixpkgs.nixlore.dev>
References: <404897@nixpkgs.nixlore.dev> <404897.rc2077449031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404897#discussion_r2080305023
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
> @@ -164,4 +164,12 @@ buildGoModule rec {
> [...]
> -}
> +}).overrideAttrs ({ goModules, ... }: {
> +  goModules = goModules.overrideAttrs ({ nativeBuildInputs ? [], ... }: {
> +    # We have to remove this setupHook, otherwise it also runs in the `goModules`
> +    # derivation and fails because `offlineCache` is missing there.
> +    nativeBuildInputs = let
> +      yarnSetupHook = lib.getName yarn-berry_4.yarnBerryConfigHook;
> +    in builtins.filter (x: lib.getName x != yarnSetupHook) nativeBuildInputs;

You can also set dontYarnBerryInstallDeps=1 if you think it's more elegant
