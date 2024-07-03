From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Switch from `mkYarnPackage` to `yarn{Config,Build}Hook`.
Date: Wed, 03 Jul 2024 07:19:11 +0000
Message-ID: <324246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324246
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~After https://github.com/NixOS/nixpkgs/pull/318015 will be~~ Now that https://github.com/NixOS/nixpkgs/pull/318015 is merged, we should start deprecate the usage of `mkYarnPackage`, because it is too complex, and hard to maintain. It also requires to vendor into Nixpkgs a `package.json` file for each such package (to avoid IFD, see https://github.com/NixOS/nixpkgs/issues/296856 ).

I'm opening this issue before #318015 is ready / merged to refer to this issue in a small documentation I will perform there.

The following list was generated with:

```sh
env NIXPKGS_ALLOW_INSECURE=1 nix eval --json -L --impure --expr '
  let
    pkgs = (builtins.getFlake "github:nixos/nixpkgs").legacyPackages.${builtins.currentSystem}; 
  in builtins.map (pPath: let
      p = builtins.baseNameOf (builtins.dirOf pPath);
    in if builtins.hasAttr p pkgs then
      if builtins.hasAttr "maintainers" pkgs.${p}.meta then 
        "- [ ] `${p}`: ${builtins.concatStringsSep " " (builtins.map (m: "@${m.github}") pkgs.${p}.meta.maintainers)}"
      else 
        "- [ ] `${p}`: no maintainers found"
    else
      "- [ ] `${p}`: did not found attribute automatically, file is `${pPath}`"
  ) [
    '"$(git grep -l mkYarnPackage pkgs | while read p; do echo \"$p\"; done)"'
  ]' | jq --raw-output '.[]'
```
- [x] `xplorer`: @dit7ya
- [x] `kuro`: @LostAttractor
- [x] `zammad`: @n0emis @Radvendii @NetaliDev
- [x] `powerdns-admin`: @Flakebi @zhaofengli
- [x] `micropad`: @rhysmdnz
- [x] `auto-changelog`: @pyrox0
- [x] `codefresh`: @takac
- [x] `diagnostic-languageserver`: @pyrox0
- [x] `dotenv-cli`: @pyrox0
- [x] `element-call`: @kilimnik
- [x] `get-graphql-schema`: @pyrox0
- [x] `gramma`: @pyrox0
- [x] `koodo-reader`: @TomaSajt
- [x] `listmonk`: @RaitoBezarius
- [x] `postlight-parser`: @viraptor
- [x] `spectral-language-server`: @momeemt
- [x] `treedome`: @tengkuizdihar
- [x] `typst-preview`: @berberman
- [x] `vim-language-server`: @doronbehar
- [x] `your_spotify`: @PatrickDaG
- [x] `your_spotify`: @PatrickDaG
- [x] `zitadel`: 
- [x] `devpod`: @maxbrunet
- [x] `yaml-language-server`: 
- [x] `prettierd`: @NotAShelf @n3oney
- [x] `react-static`: 
- [x] `apache-airflow`: @bhipple @gbpdt @ingenieroariel
- [x] `button-card`: did not found attribute automatically, file is `pkgs/servers/home-assistant/custom-lovelace-modules/button-card/default.nix`
- [x] `multiple-entity-row`: did not found attribute automatically, file is `pkgs/servers/home-assistant/custom-lovelace-modules/multiple-entity-row/default.nix`
- [x] `zigbee2mqtt-networkmap`: did not found attribute automatically, file is `pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/default.nix`
- [x] `pomerium`: @lukegb @devusb
- [x] `jellyseerr`: @camillemndn
- [x] `matrix-appservice-discord`: @pacien https://github.com/NixOS/nixpkgs/pull/493048
- [x] ~~`matrix-appservice-slack`: @beardhatcode @chvp~~
- [x] `matrix-hookshot`: @chvp
- [x] `mjolnir`: @jojosch
- [x] `grafana-image-renderer`: @Ma27
- [x] `lemmy`: did not found attribute automatically, file is `pkgs/servers/web-apps/lemmy/ui.nix`
- [ ] `meshcentral`: @Ma27 , ~~https://github.com/NixOS/nixpkgs/pull/460508~~ https://github.com/NixOS/nixpkgs/pull/493026
- [x] `pgadmin`: @gador
- [x] `synapse-admin`: @mkg20001 @Ma27
- [x] `asar`: @xvapx
- [x] `near-cli`: @Ekleog
- [x] `v2raya`: @LostAttractor
- [x] `draupnir`
- [x] `awk-language-server`
- [x] `sharedown` (no maintainers) https://github.com/NixOS/nixpkgs/pull/493097
- [x] `vimPlugins.markdown-preview-nvim` https://github.com/NixOS/nixpkgs/pull/493064

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324246
