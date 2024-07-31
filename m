From: "KucharczykL" <KucharczykL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-vkcapture does not add Game Capture to OBS Studio
Date: Wed, 31 Jul 2024 16:32:36 +0000
Message-ID: <331330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331330
X-GitHub-Login: KucharczykL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing `obs-studio` and `obs-studio-plugins.obs-vkcapture`, the Add Source dialog dost not have "Game Capture" option.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `obs-studio` and `obs-studio-plugins.obs-vkcapture`
2. Open OBS Studio
3. Click Add Source
4. See bug

### Expected behavior
Add Source will list "Game Capture" as an option.

### Screenshots
https://github.com/user-attachments/assets/c672fa52-8859-451f-8b2c-883877affa1a

### Additional context
Strangely enough, I have the package twice in my nix store:
```console
> nix-store --query --requisites /run/current-system | grep obs
/nix/store/c34zl4xwsj4z180kbqsd0757b7s4lpf7-obsidian-1.6.7
/nix/store/9axfmwd4iz7qv4y6fiyqaxzap2430k09-obs-vkcapture-1.5.1
/nix/store/x4p2la5iwk55iwk69kbkraqjamjn27y1-obs-studio-30.2.2
/nix/store/f3jdnp4xb8dsz03g60ag3rhnwr6hjmkm-obs-vkcapture-1.5.1
```
```console
> eza -T /nix/store/9axfmwd4iz7qv4y6fiyqaxzap2430k09-obs-vkcapture-1.5.1/
/nix/store/9axfmwd4iz7qv4y6fiyqaxzap2430k09-obs-vkcapture-1.5.1
├── bin
│  ├── obs-gamecapture
│  ├── obs-glcapture
│  └── obs-vkcapture
├── lib
│  ├── libVkLayer_obs_vkcapture.so
│  └── obs_glcapture
│     └── libobs_glcapture.so
└── share
   └── vulkan
      └── implicit_layer.d
         └── obs_vkcapture_32.json
```
```console
> eza -T /nix/store/f3jdnp4xb8dsz03g60ag3rhnwr6hjmkm-obs-vkcapture-1.5.1
/nix/store/f3jdnp4xb8dsz03g60ag3rhnwr6hjmkm-obs-vkcapture-1.5.1
├── bin
│  ├── obs-gamecapture
│  ├── obs-gamecapture32 -> /nix/store/9axfmwd4iz7qv4y6fiyqaxzap2430k09-obs-vkcapture-1.5.1/bin/obs-gamecapture
│  ├── obs-glcapture
│  ├── obs-glcapture32 -> /nix/store/9axfmwd4iz7qv4y6fiyqaxzap2430k09-obs-vkcapture-1.5.1/bin/obs-gamecapture
│  ├── obs-vkcapture
│  └── obs-vkcapture32 -> /nix/store/9axfmwd4iz7qv4y6fiyqaxzap2430k09-obs-vkcapture-1.5.1/bin/obs-gamecapture
├── lib
│  ├── libVkLayer_obs_vkcapture.so
│  ├── obs-plugins
│  │  └── linux-vkcapture.so
│  └── obs_glcapture
│     └── libobs_glcapture.so
└── share
   ├── obs
   │  └── obs-plugins
   │     └── linux-vkcapture
   │        └── locale
   │           ├── cs-CZ.ini
   │           ├── de-DE.ini
   │           ├── en-US.ini
   │           ├── es-ES.ini
   │           ├── fr-FR.ini
   │           ├── it-IT.ini
   │           ├── ja-JP.ini
   │           ├── pl-PL.ini
   │           ├── pt-BR.ini
   │           ├── ru-RU.ini
   │           └── uk-UA.ini
   └── vulkan
      └── implicit_layer.d
         ├── obs_vkcapture_32.json -> /nix/store/9axfmwd4iz7qv4y6fiyqaxzap2430k09-obs-vkcapture-1.5.1/share/vulkan/implicit_layer.d/obs_vkcapture_32.json
         └── obs_vkcapture_64.json
```
### Notify maintainers

@AtilaSaraiva @PedroHLC

### Metadata
```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.11 (Vicuna), 24.11.20240728.52ec9ac`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05"`
 - nixpkgs: `/nix/store/bcghcr9qwqmanpds017w75mcqda4fgab-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331330
