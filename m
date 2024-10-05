From: "CyberDruga" <CyberDruga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chatterino2: no window decoration in Gnome on non NixOS
Date: Sat, 05 Oct 2024 19:26:12 +0000
Message-ID: <345644.c2395165810@nixpkgs.nixlore.dev>
In-Reply-To: <345644@nixpkgs.nixlore.dev>
References: <345644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345644#issuecomment-2395165810
X-GitHub-Login: CyberDruga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to make the latest chatterino work as expected by overriding it's attributes to use `qt5.qtbase`:
```nix
  nixpkgs.overlays = [
    (final: prev: {
      chatterino2 = prev.chatterino2.overrideAttrs (oldAttrs: {
          buildInputs = with pkgs;[
            boost
            openssl
            libsecret
            pkg-config

            qt5.qtbase

            qt6.full
            qt5.full
            qt5.qtwayland
          ];
          cmakeFlags = [];
      });
    })
  ];
```
and most likely this works because it's running on xWayland.
![image](https://github.com/user-attachments/assets/265239b8-67e9-420d-94f3-bc2e5425916d)
