From: "alecandido" <alecandido@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prevent Brave browser to request autoupdate
Date: Fri, 16 Feb 2024 06:22:29 +0000
Message-ID: <289020.c1947823627@nixpkgs.nixlore.dev>
In-Reply-To: <289020@nixpkgs.nixlore.dev>
References: <289020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289020#issuecomment-1947823627
X-GitHub-Login: alecandido
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exploring Brave issues, like the one linked above, apparently the auto-update is a Chromium feature, even not so easy to mask for the Brave crew.

However, within Nix, Brave is prevented to auto-update, so that's not an issue on its own. But it's attempting to, and just reporting the failure. So, no trick.

I will soon check the version and report, but in case it helps, I'm using `nixpkgs-unstable` through a flake:
```nix
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
```
https://github.com/alecandido/nixpkgs/blob/0e6c317a05be1868437c7b753b42b9ad5ebab167/flake.nix#L6
and installing through NixOS:
```nix
  environment.systemPackages = with pkgs; [
    git
    firefox
    thunderbird
    kitty
    wl-clipboard
    gnome-browser-connector
    gnome-extension-manager
    brave
  ];
```
https://github.com/alecandido/nixpkgs/blob/0e6c317a05be1868437c7b753b42b9ad5ebab167/etc/nixos/default.nix#L73-L82
