From: "garylkz" <garylkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-software: no explore and search content after update
Date: Sun, 01 Dec 2024 13:09:55 +0000
Message-ID: <358118.c2509762456@nixpkgs.nixlore.dev>
In-Reply-To: <358118@nixpkgs.nixlore.dev>
References: <358118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358118#issuecomment-2509762456
X-GitHub-Login: garylkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apologies for the necroposting, but it appears the the exact issue still exists on `nixos-24.11` with this config:

```nix
  services.flatpak.enable = true; 

  systemd.services.flatpak-repo = {
    wantedBy = [ "multi-user.target" ];
    path = [ pkgs.flatpak ];
    script = ''
      flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
    '';
  };
```
