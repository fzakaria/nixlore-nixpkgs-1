From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: defaults to google search engine
Date: Fri, 06 Dec 2024 18:06:40 +0000
Message-ID: <344417.c2523878361@nixpkgs.nixlore.dev>
In-Reply-To: <344417@nixpkgs.nixlore.dev>
References: <344417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344417#issuecomment-2523878361
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I install the DuckDuckGo extension system-wide, which makes this problem go away for now. I have to do this using `programs.firefox`, though, because for Librewolf installing extensions apparently can only be done [using Home Manager](https://nixos.wiki/wiki/Librewolf).

Solution approach (click to expand)
```nix
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    librewolf
  ];

  programs.firefox = {
    enable = true;

    policies = {
      DisableTelemetry = true;
      DisableFirefoxStudies = true;
      Preferences = {
        "browser.startup.page" = 3; # Open tabs from last session
        "cookiebanners.service.mode.privateBrowsing" = 2; # Block cookie banners in private browsing
        "cookiebanners.service.mode" = 2; # Block cookie banners
        "privacy.donottrackheader.enabled" = true;
        "privacy.fingerprintingProtection" = true;
        "privacy.resistFingerprinting" = true;
        "privacy.trackingprotection.emailtracking.enabled" = true;
        "privacy.trackingprotection.enabled" = true;
        "privacy.trackingprotection.fingerprinting.enabled" = true;
        "privacy.trackingprotection.socialtracking.enabled" = true;
      };
      ExtensionSettings = {
        "jid1-ZAdIEUB7XOzOJw@jetpack" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/duckduckgo-for-firefox/latest.xpi";
          installation_mode = "force_installed";
        };
        "uBlock0@raymondhill.net" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          installation_mode = "force_installed";
        };
      };
    };
  };
}
```
Note that this also installs Firefox. That's part of the game, unfortunately.
