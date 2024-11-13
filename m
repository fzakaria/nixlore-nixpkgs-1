From: "matt1432" <matt1432@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Wed, 13 Nov 2024 05:14:48 +0000
Message-ID: <334482.rc1839415144@nixpkgs.nixlore.dev>
In-Reply-To: <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.patch.455b9ab10e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1839415144
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,343 @@
> [...]
> +
> +    services.nginx = mkIf (cfg.nginx.enable) {
> +      enable = true;
> +      virtualHosts."${cfg.nginx.hostName}" = {
> +        forceSSL = cfg.nginx.enableSSL;
> +        enableACME = cfg.nginx.enableSSL;
> +        locations."/" = {
> +          proxyPass = "http://unix:/run/pr-tracker/pr-tracker.sock:/pr-tracker.html";

@SuperSandro2000 Should the `/pr-tracker.html` here be `cfg.mountPath`?
