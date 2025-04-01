From: "mdesmedt" <mdesmedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma6 plasmashell: task manager icons break with nixos rebuild
Date: Tue, 01 Apr 2025 17:29:42 +0000
Message-ID: <322023.c2770192748@nixpkgs.nixlore.dev>
In-Reply-To: <322023@nixpkgs.nixlore.dev>
References: <322023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322023#issuecomment-2770192748
X-GitHub-Login: mdesmedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the above one-liner to a user service in my configuration.nix. This automatically applies the workaround until it can be fixed in nixpkgs or upstream. Hope this helps someone.

```
systemd.user.services.fixplasmaicons = {
  script = ''
    sed '/^launchers=/s/file:\/\/[^,]*\/\([^,/]*\)/applications:\1/g' -i ~/.config/plasma-org.kde.plasma.desktop-appletsrc
  '';
  wantedBy = [ "default.target" ];
  description = "Fix KDE Plasma task manager icons";
  serviceConfig = {
    Type = "oneshot";
  };
};
```
