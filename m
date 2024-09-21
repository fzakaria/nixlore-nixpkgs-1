From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge: remove
Date: Sat, 21 Sep 2024 02:09:12 +0000
Message-ID: <342557.rc1769450956@nixpkgs.nixlore.dev>
In-Reply-To: <342557.rc1769450247@nixpkgs.nixlore.dev>
References: <342557@nixpkgs.nixlore.dev> <342557.rc1769450247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342557#discussion_r1769450956
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -1,9 +1,17 @@
> [...]
> +}:
>  
>  {
>    options.programs.clash-verge = {
>      enable = lib.mkEnableOption "Clash Verge";
> -    package = lib.mkPackageOption pkgs "clash-verge" {};
> +    package = lib.mkPackageOption pkgs "Clash Verge" {
> +      default = "clash-verge-rev";

This would be better to use

```nix
lib.mkOption {
  type = lib.types.package;
  description = ''
    The clash-verge package to use. Available options are
    clash-verge-rev and clash-nyanpasu, both are forks of
    the original clash-verge project.
  '';
  example = "pkgs.clash-verge-rev";
}
```

Without setting the default value.
