From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE: "Mozc (Not available)" when switching input method with Ctrl+Space
Date: Thu, 28 Mar 2024 19:57:42 +0000
Message-ID: <299817.c2026004618@nixpkgs.nixlore.dev>
In-Reply-To: <299817@nixpkgs.nixlore.dev>
References: <299817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299817#issuecomment-2026004618
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was installing the addons via user packages / system packages. Instead, it needs to integrate with the `i18n.inputMethod.fcitx5.addons` property like this:

```nix
i18n.inputMethod = {
    enabled = "fcitx5";
    fcitx5.addons = with pkgs; [
        fcitx5-mozc
        fcitx5-gtk
    ];
};
```

After this, it works!
