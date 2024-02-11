From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Sun, 11 Feb 2024 22:18:09 +0000
Message-ID: <286522.rc1485675709@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478646278@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478646278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1485675709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma6.nix b/nixos/modules/services/x11/desktop-managers/plasma6.nix
> @@ -0,0 +1,263 @@
> [...]
> +      # kde.enableKwallet = true;
> +      kde = {};
> +      kde-fingerprint = lib.mkIf config.services.fprintd.enable { fprintAuth = true; };
> +      kde-smartcard = lib.mkIf config.security.pam.p11.enable { p11Auth = true; };
> +    };
> +
> +    programs.dconf.enable = true;
> +    programs.firefox.nativeMessagingHosts.packages = [kdePackages.plasma-browser-integration];

The linked PR got merged. Can you add the following to enable the browser integration?

```
  programs.chromium = {
    enablePlasmaBrowserIntegration = true;
    plasmaBrowserIntegrationPackage = pkgs.kdePackages.plasma-browser-integration;
  };
```
