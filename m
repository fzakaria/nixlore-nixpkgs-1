From: "jmidgren" <jmidgren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.firefox.nativeMessagingHosts not working
Date: Tue, 27 Jan 2026 13:57:23 +0000
Message-ID: <281710.c3805359253@nixpkgs.nixlore.dev>
In-Reply-To: <281710@nixpkgs.nixlore.dev>
References: <281710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281710#issuecomment-3805359253
X-GitHub-Login: jmidgren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has anyone had any luck with plasma-browser-integration on Plasma 6 with Wayland?

I'm on 25.11 stable and my configuration is basically like this:
```nix
    services.displayManager.sddm.enable = true;
    services.desktopManager.plasma6.enable = true;
    environment.systemPackages = with pkgs; [
      kdePackages.plasma-browser-integration
      kdePackages.plasma-wayland-protocols
    ];
    programs.firefox.enable = true;
```

I have the plasma-integration Firefox add-on installed, but when checking its preferences only an error message is shown:

---

### Failed to connect to the native host.

Make sure the 'plasma-browser-integration' package is installed correctly and that you are running Plasma 5.13 or later.

---

I think that I have seen the actual preferences show briefly, but it has then soon been replaced by the error message again. Maybe the program crashes so that there is nothing for the Firefox plugin to communicate with?
