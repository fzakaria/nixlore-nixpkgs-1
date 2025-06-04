From: "heyzec" <heyzec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM Astronau theme: Theme doesn't ship with all the necessary fonts
Date: Wed, 04 Jun 2025 07:17:04 +0000
Message-ID: <399214.c2938894163@nixpkgs.nixlore.dev>
In-Reply-To: <399214@nixpkgs.nixlore.dev>
References: <399214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399214#issuecomment-2938894163
X-GitHub-Login: heyzec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package does ship the fonts but the theme is unable to find them because it is not added to fontconfig. Here's a workaround:
```nix
fonts.fontconfig.localConf = ''
  <?xml version="1.0"?>
  <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
  <fontconfig>
    <dir>/run/current-system/sw/share/sddm/themes/sddm-astronaut-theme/Fonts</dir>
  </fontconfig>
'';
```
It's not obvious to me how this can be fixed by editing the sddm-astronaut theme.
