From: "michelealbrigo" <michelealbrigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: thunderbird: Calendar does not work
Date: Thu, 15 May 2025 09:15:37 +0000
Message-ID: <407300.c2883131494@nixpkgs.nixlore.dev>
In-Reply-To: <407300@nixpkgs.nixlore.dev>
References: <407300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407300#issuecomment-2883131494
X-GitHub-Login: michelealbrigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding some further info, since I was opening an issue myself for Thunderbird problems.

Aside from confirming this very same problem (no calendar), I can't open the "hamburger menu" (3 lines top right), and TB does not load the OWL extension anymore, after latest update. I switched the package to `thunderbird-esr` as a temporary workaround. According to `nvd` this also changes `icu4c` version, so this might be related.

```
Version changes:
[C.]  #1  icu4c                  76.1 x2, 76.1-dev, 77.1 -> 73.2, 76.1 x2, 76.1-dev, 77.1
[C*]  #2  thunderbird            138.0 -> 128.10.0esr, 138.0
[C.]  #3  thunderbird-unwrapped  138.0 -> 128.10.0esr, 138.0
```

I can replicate the problem on two different machines, a physical one with KDE Plasma and a virtual one with Gnome, both on the latest unstable.

Thunderbird module for my config:

```
{ pkgs, ... }:

{
  config = {
    environment = {
      systemPackages = with pkgs; [
        thunderbird
      ];
    };
    programs = {
      thunderbird = {
        enable = true;
        policies = {
          DisableAppUpdate = true;
          DisableMasterPasswordCreation = true;
          DisableTelemetry = true;
          ExtensionSettings = {
            "*" = {
              allowed_types = [ "dictionary" "locale" ];
              installation_mode = "blocked";
            };
            # Italian dictionary
            "it-IT@dictionaries.addons.mozilla.org" = {
              install_url = "https://addons.thunderbird.net/thunderbird/downloads/latest/dizionario-italiano/addon-3053-latest.xpi";
              installation_mode = "force_installed";
            };
            # Italian language pack
            "langpack-it@thunderbird.mozilla.org" = {
              install_url = "https://addons.thunderbird.net/thunderbird/downloads/latest/tb-langpack-it/latest.xpi";
              installation_mode = "force_installed";
            };
            # OWL for Exchange
            "owl@beonex.com" = {
              install_url = "https://addons.thunderbird.net/thunderbird/downloads/latest/owl-for-exchange/latest.xpi";
              installation_mode = "force_installed";
            };
          };
          ExtensionUpdate = true;
          PasswordManagerEnabled = true;
        };
      };
    };
  };
}
```
