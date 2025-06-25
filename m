From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Wed, 25 Jun 2025 12:07:11 +0000
Message-ID: <419487.rc2166556226@nixpkgs.nixlore.dev>
In-Reply-To: <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2166556226
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/timekpr.nix b/nixos/modules/services/security/timekpr.nix
> @@ -0,0 +1,47 @@
> [...]
> +{
> +  options = {
> +    services.timekpr = {
> +      package = lib.mkPackageOption pkgs "timekpr" { };
> +      enable = lib.mkEnableOption "Timekpr-nExT, a fresh, simple and easy to use screen time managing application that helps optimizing time spent at computer for your subordinates, children or even for yourself";
> +    };
> +  };
> +  config = lib.mkIf cfg.enable {

Although, I'd consider adding a blank line between `options` and `config`

```suggestion

  config = lib.mkIf cfg.enable {
```
