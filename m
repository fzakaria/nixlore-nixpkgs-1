From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onlyoffice-desktopeditors: installed fonts not listed
Date: Mon, 13 Jan 2025 21:44:30 +0000
Message-ID: <373521.c2588283507@nixpkgs.nixlore.dev>
In-Reply-To: <373521@nixpkgs.nixlore.dev>
References: <373521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373521#issuecomment-2588283507
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rigged this up:

```nix
# in configuration.nix

# onlyoffice has trouble with symlinks: https://github.com/ONLYOFFICE/DocumentServer/issues/1859
system.userActivationScripts = {
  copy-fonts-local-share = {
    text = ''
      rm -rf ~/.local/share/fonts
      mkdir -p ~/.local/share/fonts
      cp ${pkgs.corefonts}/share/fonts/truetype/* ~/.local/share/fonts/
      chmod 544 ~/.local/share/fonts
      chmod 444 ~/.local/share/fonts/*
    '';
  };
};
```

adding more fonts (provided they're in nixpkgs), is a matter of adding extra `cp ...` lines
