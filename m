From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: init
Date: Thu, 10 Oct 2024 22:55:34 +0000
Message-ID: <347805.rc1796192837@nixpkgs.nixlore.dev>
In-Reply-To: <347805.patch.5a5c04d1ea83@nixpkgs.nixlore.dev>
References: <347805@nixpkgs.nixlore.dev> <347805.patch.5a5c04d1ea83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347805#discussion_r1796192837
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
> @@ -0,0 +1,159 @@
> [...]
> +in
> +{
> +  options.services.zapret = {
> +    enable = lib.mkEnableOption "Enable Zapret DPI bypass service.";
> +    package = lib.mkPackageOption pkgs "zapret" { };
> +    params = lib.mkOption {
> +      default = null;
> +      type = with lib.types; listOf str;

```suggestion
      default = null;
      type = with lib.types; nullOr (listOf str);
```
You'll get a type error without `nullOr` here.
