From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/urlwatch: init module
Date: Mon, 07 Jul 2025 20:50:38 +0000
Message-ID: <423275.rc2190989777@nixpkgs.nixlore.dev>
In-Reply-To: <423275.patch.99ab16481b23@nixpkgs.nixlore.dev>
References: <423275@nixpkgs.nixlore.dev> <423275.patch.99ab16481b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423275#discussion_r2190989777
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/urlwatch.nix b/nixos/modules/services/monitoring/urlwatch.nix
> @@ -0,0 +1,83 @@
> [...]
> +}:
> +let
> +  cfg = config.services.urlwatch;
> +  format = pkgs.formats.yaml { };
> +  configurationFile = format.generate "urlwatch.yaml" cfg.configuration;
> +  urlsFile = pkgs.writeText "urls.yaml" (
> +    with builtins; concatStringsSep "---\n" (map readFile (map (format.generate "jobfile") cfg.jobs))
> +  );

imho a lib.pipe would be less messy
```suggestion
  urlsFile = lib.pipe cfg.jobs [
    (map (format.generate "jobfile"))
    (map builtins.readFile)
    (concatStringsSep "---\n")
    (pkgs.writeText "urls.yaml")
  ];
```
