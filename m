From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Sat, 19 Oct 2024 15:23:16 +0000
Message-ID: <348588.rc1807385562@nixpkgs.nixlore.dev>
In-Reply-To: <348588.patch.80ea320fe72b@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev> <348588.patch.80ea320fe72b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#discussion_r1807385562
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -0,0 +1,118 @@
> [...]
> +{
> +  options.services.swapspace = {
> +    enable = mkEnableOption "Swapspace, a dynamic swap space manager";
> +    package = mkPackageOption pkgs "swapspace" { };
> +    extraArgs = mkOption {
> +      type = types.str;
> +      default = "";
> +      example = "-P -v";

```suggestion
      example = [ "-P" "-v" ];
```
