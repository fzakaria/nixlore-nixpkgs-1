From: "JManch" <JManch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firewall: add defaultInterfaces option
Date: Sun, 28 Dec 2025 20:03:23 +0000
Message-ID: <288926.rc2649900717@nixpkgs.nixlore.dev>
In-Reply-To: <288926.rc2649363957@nixpkgs.nixlore.dev>
References: <288926@nixpkgs.nixlore.dev> <288926.rc2649363957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288926#discussion_r2649900717
X-GitHub-Login: JManch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
> @@ -278,13 +278,35 @@ in
> [...]
> +            defaultInterfaces = lib.genAttrs cfg.defaultInterfaces (
> +              interface:
> +              lib.mapAttrs (
> +                option: _: cfg.${option} ++ cfg.interfaces.${interface}.${option} or [ ]
> +              ) commonOptions
> +            );
> +          in
> +          defaultInterface // cfg.interfaces // defaultInterfaces;

Setting the rank of the `mkMerge` to anything (`mkOptionDefault`, `mkDefault`, `mkForce`, ...) gives me this error:
```
{ _type = «error: A definition for option `networking.firewall.allInterfaces._type' is not of type `submodule'. TypeError: Definition values:
- In `/nix/store/j009gqj7fzr8j7qjg0v88k9f8havbz1x-source/nixos/modules/services/networking/firewall.nix': "merge"»; contents = «error: A definition for option `networking.firewall.allInterfaces.contents' is not of type `submodule'. TypeError: Definition values:
- In `/nix/store/j009gqj7fzr8j7qjg0v88k9f8havbz1x-source/nixos/modules/services/networking/firewall.nix':
    [
      {
        virbr0 = {
          allowedTCPPortRanges = [ ];
          allowedTCPPorts = [
    ...»; }
```
Using `mkOptionDefault` for all submodule values works:
```nix
networking.firewall.allInterfaces =
  let
    defaultConfig = lib.mapAttrs (option: _: cfg.${option}) commonOptions;
  in
  lib.mkMerge (
    lib.optional (cfg.defaultInterfaces == [ ]) { default = lib.mkOptionDefault defaultConfig; }
    ++ [ (lib.mapAttrs (_: v: lib.mkOptionDefault v) cfg.interfaces) ]
    ++ [ (lib.genAttrs cfg.defaultInterfaces (_: lib.mkOptionDefault defaultConfig)) ]
  );
```
But is this correct and preferable?
