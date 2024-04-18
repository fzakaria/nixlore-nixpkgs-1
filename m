From: "lewalkingdad" <lewalkingdad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.plugins.addPlugins doesn't seem to work with IntelliJ Idea Ultimate 2024.1
Date: Thu, 18 Apr 2024 02:08:11 +0000
Message-ID: <304951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304951
X-GitHub-Login: lewalkingdad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to install a set of plugins using `jetbrains.plugins.addPlugins` with both supported and custom plugins. There are no errors with the derivation but when I open `idea-ultimate` the plugins are not installed.

My current derivation:
```
(pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-ultimate [
      "nixidea"
      (pkgs.stdenv.mkDerivation {
        name = "payara-platform-tools";
        version = "1.8.0";
        src = pkgs.fetchurl { url = "https://downloads.marketplace.jetbrains.com/files/15114/519432/Payara-1.8.0.zip"; hash = "sha256-ybmuCRPWrDKy6XOwNaQwbzbeYd+x6PeFEGa5zkCN9cU="; };
        dontUnpack = true;
        installPhase = ''
          mkdir -p $out
          cp $src $out
        '';
      })
      (pkgs.stdenv.mkDerivation {
        name = "jetbrains-ai-assistant";
        version = "242.7223";
        src = pkgs.fetchurl { url = "https://downloads.marketplace.jetbrains.com/files/22282/523472/ml-llm-242.7223.zip"; hash = "sha256-VpuWulJuMhrkuuTKVcgao51+T6nCcMlAVfuedZy6f/E="; };
        dontUnpack = true;
        installPhase = ''
          mkdir -p $out
          cp $src $out
        '';
      })
    ])
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix repl --expr 'import <nixpkgs>{config.allowUnfree = true; }'`
2. `:b jetbrains.plugins.addPlugins jetbrains.idea-ultimate [ "nixidea" ]`
3. Execute `bin/idea-ultimate` from the output produced by the derivation above.

### Expected behavior
NixIDEA plugin is installed and shows up in the Installed Plugins panel or settings.

### Context
```console
nix run nixpkgs#nix-info -- -m
```
Returns:

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.0-asahi, NixOS, 24.05 (Uakari), 24.05.20240416.5672bc9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.2`
 - nixpkgs: `github.com/nixos/nixpkgs/5672bc9dbf9d88246ddab5ac454e82318d094bb8`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304951
