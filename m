From: "alexyao2015" <alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/plasma6: Favorites not reloading
Date: Sun, 08 Jun 2025 22:54:41 +0000
Message-ID: <414909.c2954315768@nixpkgs.nixlore.dev>
In-Reply-To: <414909@nixpkgs.nixlore.dev>
References: <414909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414909#issuecomment-2954315768
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added the following so at least I don't have this issue anymore.
```
system.userActivationScripts = {
  "restart-plasma" = ''
      ${pkgs.systemd}/bin/systemctl restart --user plasma-plasmashell.service
    '';
};
```
