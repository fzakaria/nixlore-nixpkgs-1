From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wg-access-server: init at 0.12.1
Date: Tue, 12 Mar 2024 13:41:19 +0000
Message-ID: <272895.rc1521487691@nixpkgs.nixlore.dev>
In-Reply-To: <272895.patch.369cfec06d76@nixpkgs.nixlore.dev>
References: <272895@nixpkgs.nixlore.dev> <272895.patch.369cfec06d76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272895#discussion_r1521487691
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wg-access-server.nix b/nixos/modules/services/networking/wg-access-server.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +  options.services.wg-access-server = {
> +    enable = mkEnableOption "wg-access-server";
> +
> +    package = mkPackageOption pkgs "wg-access-server" { };
> +
> +    settings = mkOption {
> +      type = settingsFormat.type;

Should be a freeformType, something along the lines of

```nix
settings = mkOption {
  type = lib.types.submodule {
    freeformType = settingsFormat.type;
    options.dns.enabled = mkOption {
      type = types.bool;
      default = true;
    };
    options.storage = mkOption {
      type = types.str;
      default = "sqlite3://db.sqlite";
    };
  };
};
```

Which gives us proper documentation and type checking for known values.
