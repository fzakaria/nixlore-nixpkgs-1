From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jotta-cli: init jotta-cli
Date: Tue, 09 Apr 2024 12:47:36 +0000
Message-ID: <302570.rc1557575427@nixpkgs.nixlore.dev>
In-Reply-To: <302570.patch.021a0ffe57d5@nixpkgs.nixlore.dev>
References: <302570@nixpkgs.nixlore.dev> <302570.patch.021a0ffe57d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302570#discussion_r1557575427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jotta-cli.nix b/nixos/modules/services/networking/jotta-cli.nix
> @@ -0,0 +1,41 @@
> [...]
> +    systemd.user.services.jottad = {
> +
> +      description = "Jottacloud Command-line Tool daemon";
> +
> +      serviceConfig = {
> +        Type = "notify";
> +        EnvironmentFile = "-%h/.config/jotta-cli/jotta-cli.env";
> +        ExecStart = "${pkgs.jotta-cli}/bin/jottad ${concatStringsSep " " cfg.options}";

```suggestion
        ExecStart = "${lib.getExe cfg.package} ${concatStringsSep " " cfg.options}";
```
Please add a package option
