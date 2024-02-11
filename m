From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hotcrp: init at 3.0b3
Date: Sun, 11 Feb 2024 05:12:59 +0000
Message-ID: <275405.rc1485467166@nixpkgs.nixlore.dev>
In-Reply-To: <275405.patch.f7f7d3d0eba8@nixpkgs.nixlore.dev>
References: <275405@nixpkgs.nixlore.dev> <275405.patch.f7f7d3d0eba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275405#discussion_r1485467166
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hotcrp.nix b/nixos/modules/services/web-apps/hotcrp.nix
> @@ -0,0 +1,199 @@
> [...]
> +  phpExt = pkgs.php81.buildEnv {
> +    extensions = { all, ... }: with all; [ mbstring intl mysqlnd ];
> +  };
> +in
> +  {
> +  # Interface
> +  options.services.hotcrp = {
> +    enable = mkEnableOption (lib.mdDoc "Hotcrp web application");

```suggestion
    enable = mkEnableOption "Hotcrp web application";
```
`lib.mdDoc` is now just an alias and can be safely removed everywhere.
see https://github.com/NixOS/nixpkgs/commit/d36f950d405369abca5144b14a201bc25c4a080a and https://github.com/NixOS/nixpkgs/pull/237557
