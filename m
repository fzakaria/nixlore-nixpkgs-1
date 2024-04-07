From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefoxpwa : No such file or directory (os error 2)
Date: Sun, 07 Apr 2024 21:25:48 +0000
Message-ID: <302431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302431
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing firefoxpwa and installing one PWA, when I try to launch it, I get this error : `No such file or directory (os error 2)`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install firefoxpwa this way in /etc/nixos/configuration.nix :
```
{ config, pkgs, lib, inputs, ... }:

{
  environment.systemPackages = with pkgs; [
    inputs.nixpkgs_unstable.legacyPackages."${pkgs.system}".firefoxpwa
  ];
  programs.firefox = {
    enable = true;
    package = pkgs.firefox;
    nativeMessagingHosts.packages = with pkgs; [
      browserpass
      inputs.nixpkgs_unstable.legacyPackages."${pkgs.system}".firefoxpwa
    ];
  };
```
2. Install firefox extension https://addons.mozilla.org/fr/firefox/addon/pwas-for-firefox/
3. be sure this folder exists : ~/.local/share/icons/hicolor/ to solve this issue : https://github.com/NixOS/nixpkgs/issues/301194
4. Install a PWA
5. Launch the PWA
6. Get the following error : `No such file or directory (os error 2)`

### Expected behavior
The PWA should launch

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/464782/b5f29a22-71ba-4f53-b9e2-8d6108b10b3a)

### Additional context
flake.nix file : 
```
{
  description = "Thatoo's flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-23.11";
    nixpkgs_unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = inputs@{ self, nixpkgs, ... }: {

    nixosConfigurations.default = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./configuration.nix
      ];
    };
  };
}
```


### Notify maintainers

@camillemndn
@pasqui23

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.84, NixOS, 23.11 (Tapir), 23.11.20240406.e38d7cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/302431
