From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pyload: init module
Date: Mon, 25 Dec 2023 19:28:26 +0000
Message-ID: <276547.rc1436143944@nixpkgs.nixlore.dev>
In-Reply-To: <276547.patch.70d0a6e54786@nixpkgs.nixlore.dev>
References: <276547@nixpkgs.nixlore.dev> <276547.patch.70d0a6e54786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276547#discussion_r1436143944
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pyload.nix b/nixos/modules/services/networking/pyload.nix
> @@ -0,0 +1,145 @@
> [...]
> +{
> +  meta.maintainers = with lib.maintainers; [ ambroisie ];
> +
> +  options = with lib; {
> +    services.pyload = {
> +      enable = mkEnableOption "pyload download manager";
> +
> +      package = mkPackageOption pkgs "pyload-ng" { };

Arguably should be
```suggestion
      package = mkPackageOption pkgs "pyload" { default = [ "pyload-ng" ]; };
```
