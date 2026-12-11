From: "ismay-tue" <ismay-tue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luciole: init at 1.1.0
Date: Fri, 11 Dec 2026 13:40:23 +0000
Message-ID: <589626.c7622297797@nixpkgs.nixlore.dev>
In-Reply-To: <589626@nixpkgs.nixlore.dev>
References: <589626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589626#issuecomment-7622297797
X-GitHub-Login: ismay-tue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211134023.EbxZlw988oJK_x_fafoY68gQNdvU6qZM5fLuDRGBCfM@z>

For those looking to set up luciole as a file chooser, all that's needed is this nixos config (assuming that luciole is installed):

```nix
xdg.portal = {
  enable = true;
  # adapt config.sway to whichever environment you use (config.common is also possible)
  config.sway = {
    # other portals omitted

    "org.freedesktop.impl.portal.FileChooser" = "luciole";
  };
};
```
The catch is that config.common can be overridden by more specific config (like config.sway). A good way to test the file chooser portal for me was the upload file dialog with firefox. Hope that helps.
