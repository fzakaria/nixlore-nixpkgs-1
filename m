From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Sat, 19 Oct 2024 15:22:44 +0000
Message-ID: <348588.rc1807385468@nixpkgs.nixlore.dev>
In-Reply-To: <348588.patch.80ea320fe72b@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev> <348588.patch.80ea320fe72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#discussion_r1807385468
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -0,0 +1,118 @@
> [...]
> +  configFile = pkgs.writeText "swapspace.conf" (lib.generators.toKeyValue { } cfg.settings);
> +in
> +{
> +  options.services.swapspace = {
> +    enable = mkEnableOption "Swapspace, a dynamic swap space manager";
> +    package = mkPackageOption pkgs "swapspace" { };
> +    extraArgs = mkOption {
> +      type = types.str;

```suggestion
      type = types.listOf types.str;
```
How about making this a list of strings, so that different arguments can be added in different modules?
