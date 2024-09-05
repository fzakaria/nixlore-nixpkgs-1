From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: moonlight-qt: incorrect window decorations on GNOME (nixos unstable)
Date: Thu, 05 Sep 2024 10:29:07 +0000
Message-ID: <339608.c2331172290@nixpkgs.nixlore.dev>
In-Reply-To: <339608@nixpkgs.nixlore.dev>
References: <339608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339608#issuecomment-2331172290
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please test if this fixes the problem?

``` nix
  {
    qt = {
      enable = true;
      platformTheme = "gnome";
      style = "adwaita"; # or "adwaita-dark"
    };
  }
```

Add to `/etc/nixos/configuration.nix`, run `nixos-rebuild switch`, and relogin or reboot.

For reference: https://jgrulich.cz/2023/03/08/explained-qgnomeplatform-and-adwaita-qt/

Beware of: https://github.com/NixOS/nixpkgs/blob/b38a69d58dadefebea5de460393eb382a39d8ff4/nixos/doc/manual/release-notes/rl-2311.section.md?plain=1#L695-L710
