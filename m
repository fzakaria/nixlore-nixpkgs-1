From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Tue, 06 Feb 2024 23:14:05 +0000
Message-ID: <286522.rc1480648095@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478646278@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478646278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1480648095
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

Yes, exactly.

Can we merge #232528 beforehand?

Then we only need to set the following and things work:

```
programs.chromium = {
  enablePlasmaBrowserIntegration = true;
  plasmaBrowserIntegrationPackage = pkgs.kdePackages.plasma-browser-integration;
};
```

![image](https://github.com/NixOS/nixpkgs/assets/7258858/f9174c09-7334-4670-9e23-9067af627a49)
