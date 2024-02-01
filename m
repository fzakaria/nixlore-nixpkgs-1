From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Thu, 01 Feb 2024 20:54:55 +0000
Message-ID: <278454.rc1475135239@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1475135239
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,87 @@
> [...]
> +  pkg = pkgs.mealie;
> +
> +  # TODO Fix ingredient quantities NLP recognition
> +in
> +{
> +  options.services.mealie = {
> +    enable = lib.mkEnableOption "Mealie, a recipe manager and meal planner";
> +

You could consider making the package configurable. It makes it a bit easier to override.

```suggestion
  pkg = cfg.package;

  # TODO Fix ingredient quantities NLP recognition
in
{
  options.services.mealie = {
    enable = lib.mkEnableOption "Mealie, a recipe manager and meal planner";
    package = mkPackageOption pkgs "mealie" { };
```
