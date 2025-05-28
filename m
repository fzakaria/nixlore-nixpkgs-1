From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] nixos/nufetch: init module
Date: Wed, 28 May 2025 20:17:13 +0000
Message-ID: <411780.rc2112674649@nixpkgs.nixlore.dev>
In-Reply-To: <411780.patch.2ea89357ff1c@nixpkgs.nixlore.dev>
References: <411780@nixpkgs.nixlore.dev> <411780.patch.2ea89357ff1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411780#discussion_r2112674649
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nufetch/nufetch.nix b/nixos/modules/programs/nufetch/nufetch.nix
> @@ -0,0 +1,180 @@
> [...]
> +  configFile = pkgs.writeText "nufetch.conf" (import ./lib/config-maker.nix { inherit cfg lib; });
> +in
> +{
> +
> +  config = mkIf config.programs.nufetch.enable {
> +    environment.systemPackages = [
> +      (pkgs.writeShellScriptBin "neofetch" ''
> +        exec ${pkgs.nufetch-for-nixos-module}/bin/neofetch --config /etc/nufetch.conf "$@"

```suggestion
        exec ${lib.getExe pkgs.nufetch-for-nixos-module} --config /etc/nufetch.conf "$@"
```
