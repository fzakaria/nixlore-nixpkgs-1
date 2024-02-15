From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: where-is-my-sddm theme doesn't display background image
Date: Thu, 15 Feb 2024 15:48:00 +0000
Message-ID: <289060.c1946375345@nixpkgs.nixlore.dev>
In-Reply-To: <289060@nixpkgs.nixlore.dev>
References: <289060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289060#issuecomment-1946375345
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I execute `ls /etc/nixos/`

oops, it turns out the ini generator has limitations, try it like this:

```nix
(where-is-my-sddm-theme.override {
    themeConfig.General = {
        background = toString ./login-background.jpg;
        backgroundMode = "fill";
    };
})
```
