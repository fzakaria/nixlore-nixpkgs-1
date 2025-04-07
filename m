From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation doesn't evaluate with custom module adding `config` & `options` to a submodule
Date: Mon, 07 Apr 2025 15:55:59 +0000
Message-ID: <396849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396849
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the following expression (called `foo.nix`)
```nix
{ lib, pkgs, ... }:
with lib;
{
  config = {
    documentation.nixos.includeAllModules = true;
  };
  options = {
    services.nginx.virtualHosts = mkOption {
      type = types.attrsOf (types.submodule ({ config, ... }: {
        options = {
          enableRejectAllRobotsTxt = mkEnableOption "adding a robots.txt that prohibits any scraping";
        };
        config = mkMerge [
          (mkIf config.enableRejectAllRobotsTxt {
            locations."= /robots.txt".alias = pkgs.writeText "robots.txt" ''
              User-agent: *
              Disallow: /
            '';
          })
        ];
      }));
    };
  };
}
```
the evaluation of the manual (with `nix build -L -f nixos/release.nix --arg supportedSystems '[ builtins.currentSystem ]' --builders '' --arg configuration ./foo.nix`) fails like this:
```
error:
       … while calling the 'deepSeq' builtin
         at /home/ma27/Projects/nixpkgs/lib/customisation.nix:479:35:
          478|     in
          479|     if drv == null then null else deepSeq drv' drv';
             |                                   ^
          480|

       … while evaluating the attribute 'outPath'
         at /home/ma27/Projects/nixpkgs/lib/customisation.nix:468:13:
          467|           value = commonAttrs // {
          468|             outPath = output.outPath;
             |             ^
          469|             drvPath = output.drvPath;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The option `services.nginx.virtualHosts.<name>.locations' does not exist. Definition values:
       - In `/home/ma27/Projects/nixpkgs/foo.nix':
           {
             _type = "if";
             condition = false;
             content = {
               "= /robots.txt" = {
           ...
```
It seems as if `config` from the submodule gets evaluated, but the remaining submodule options are missing.
The evaluation error disappears once you remove the `config` block in the submodule. The `enableRejectAllRobotsTxt` option appears in the manual as expected.

I managed to reproduce this back to release-22.05, so exact nixpkgs rev doesn't really matter.

cc @roberth @infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/issues/396849
