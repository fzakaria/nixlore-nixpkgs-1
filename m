From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/garage: Adding LoadCredential and default rpc_bind_addr
Date: Wed, 09 Oct 2024 20:03:46 +0000
Message-ID: <300100.rc1794158906@nixpkgs.nixlore.dev>
In-Reply-To: <300100.patch.8ea634670dd0@nixpkgs.nixlore.dev>
References: <300100@nixpkgs.nixlore.dev> <300100.patch.8ea634670dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300100#discussion_r1794158906
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -53,24 +59,21 @@ in
> [...]
>        description = "Garage configuration, see <https://garagehq.deuxfleurs.fr/documentation/reference-manual/configuration/> for reference.";
>      };
> 
> -    package = mkOption {
> -      type = types.package;
> -      description = "Garage package to use, needs to be set explicitly. If you are upgrading from a major version, please read NixOS and Garage release notes for upgrade instructions.";
> -    };
> +    package = mkPackageOptionMD pkgs "garage" { };

```suggestion
    package = mkPackageOption pkgs "garage" { };
```
