From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Thu, 22 Feb 2024 01:49:10 +0000
Message-ID: <286522.c1958515053@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1958515053
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
Looks like the script is still not getting all the dependencies: I had a very buggy screenshare using xdg-desktop-portal-kde until I added the following to the build inputs:
```
with pkgs; [
     libepoxy
     mesa
     pipewire
     pcre
]
```
(Most likely pipewire specifically fixed it)
This is the derivation I got those packages from(the xdg-desktop-portal-kde for plasma5):
https://github.com/NixOS/nixpkgs/blob/98b00b6947a9214381112bdb6f89c25498db4959/pkgs/desktops/plasma-5/xdg-desktop-portal-kde.nix
