From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome: many apps don't react at ctrl+backspace
Date: Tue, 04 Feb 2025 09:04:02 +0000
Message-ID: <320799.c2633280329@nixpkgs.nixlore.dev>
In-Reply-To: <320799@nixpkgs.nixlore.dev>
References: <320799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320799#issuecomment-2633280329
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been using a home-manager configuration like:

```nix
{
  dconf.settings."org/gnome/desktop/input-sources".xkb-options = [];
}
```

And when I apply it, it works. But after a reboot, it's reset to `terminate:ctrl_alt_bksp` and broken again. I have to re-apply it.

Then I noticed [this message suggesting to configure it with `localectl`](https://gitlab.gnome.org/GNOME/gtk/-/issues/570#note_2091686). Of course, it doesn't make sense to do it like that in NixOS, so I went to see how to declare that configuration and... look what I found:

https://github.com/NixOS/nixpkgs/blob/fecfeb86328381268e29e998ddd3ebc70bbd7f7c/nixos/modules/services/x11/xserver.nix#L385

It's configured like that by default!

It doesn't make sense to have such a default these days, when X11 is less used and Wayland doesn't make use of such shortcut, but instead gets broken as seen in this issue.

I'll test for a few days with that setting forced to `""` and will propose a PR if it fixes the issue.
