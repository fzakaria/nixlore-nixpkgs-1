From: "BlueDrink9" <BlueDrink9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mullvad VPN block all connections when install as NixOS service
Date: Sun, 19 Apr 2026 06:14:47 +0000
Message-ID: <281102.c4275316068@nixpkgs.nixlore.dev>
In-Reply-To: <281102@nixpkgs.nixlore.dev>
References: <281102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281102#issuecomment-4275316068
X-GitHub-Login: BlueDrink9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS option to prevent this happening again/make lockdown mode at least vaguely declarative

```nix
  system.activationScripts.noMullvadLockdown = {
    supportsDryActivation = true;
    text = ''
        if [ "$NIXOS_ACTION" = 'dry-activate' ]; then
          echo "Dry run: mullvad lockdown-mode off"
        else
          ${pkgs.mullvad}/bin/mullvad lockdown-mode set off
        fi
    '';
  };
```
