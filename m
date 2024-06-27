From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Thu, 27 Jun 2024 11:18:08 +0000
Message-ID: <314440.rc1656955302@nixpkgs.nixlore.dev>
In-Reply-To: <314440.patch.88fb6d37e393@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev> <314440.patch.88fb6d37e393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#discussion_r1656955302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
> @@ -86,6 +88,25 @@
> [...]
> +        checkConfig-success =
> +          let host = nixos {
> +              services.radicle.settings = {
> +                node.alias = "foo";
> +              };
> +            };
> +          in
> +          host.config.services.radicle.configFile;

```suggestion
        checkConfig-success = (nixos {
          services.radicle.settings = {
            node.alias = "foo";
          };
        }).config.services.radicle.configFile;
```
