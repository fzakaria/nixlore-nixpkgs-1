From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] widevine-cdm: add aarch64 support
Date: Wed, 12 Feb 2025 11:45:03 +0000
Message-ID: <343393.c2653475900@nixpkgs.nixlore.dev>
In-Reply-To: <343393@nixpkgs.nixlore.dev>
References: <343393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343393#issuecomment-2653475900
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to play Netflix with error `M7701-1003`. Am I holding this wrong?

 - system: `"aarch64-linux"`
 - host os: `Linux 6.14.0-rc2, NixOS, 25.05 (Warbler), 25.05.20250212.6b8919f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.1`
 - nixpkgs: `/nix/store/mchpjarnch4b76xzjhvklwm1n3brssm3-source`

home-manager:

    programs = {
      chromium = {
        enable = true;
        commandLineArgs = [ "--ozone-platform=wayland" ];
        package = pkgs.ungoogled-chromium.override { enableWideVine = true; };
      };
    };

```
$ find /nix/store/ -name libwidevinecdm.so -exec shasum '{}' ';'
da39a3ee5e6b4b0d3255bfef95601890afd80709  /nix/store/60xbi2dm1f3d2hqsbakikmaw1wmvkp0k-widevine-cdm-120.0.6098.0-7a3928f/share/google/chrome/WidevineCdm/_platform_specific/linux_x64/libwidevinecdm.so
da39a3ee5e6b4b0d3255bfef95601890afd80709  /nix/store/nz9dghip381670mdq0nh1lnnw7zfmvlg-ungoogled-chromium-unwrapped-133.0.6943.53-wv/libexec/chromium/WidevineCdm/_platform_specific/linux_x64/libwidevinecdm.so
```
