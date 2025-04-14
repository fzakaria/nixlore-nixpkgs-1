From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rush: init module
Date: Mon, 14 Apr 2025 07:09:07 +0000
Message-ID: <398463.rc2041538738@nixpkgs.nixlore.dev>
In-Reply-To: <398463.patch.24ad63ef2a4c@nixpkgs.nixlore.dev>
References: <398463@nixpkgs.nixlore.dev> <398463.patch.24ad63ef2a4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398463#discussion_r2041538738
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rush.nix b/nixos/modules/programs/rush.nix
> @@ -0,0 +1,127 @@
> [...]
> +{
> +  meta.maintainers = with lib.maintainers; [
> +    c4f3z1n
> +  ];
> +
> +  options.programs.rush = with lib.types; {
> +    enable = lib.mkEnableOption "Whether to enable Restricted User Shell." // {
> +      default = opt.global.isDefined || opt.rules.isDefined;

```suggestion
    enable = lib.mkEnableOption "Restricted User Shell";
```
1. `mkEnableOption` already prepends "whether to enable".
2. Do not enable the module based on the config existence, modules should be opt-in.
