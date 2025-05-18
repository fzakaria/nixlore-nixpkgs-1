From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-software: Missing icon during update refresh
Date: Sun, 18 May 2025 16:44:31 +0000
Message-ID: <408341.c2889091969@nixpkgs.nixlore.dev>
In-Reply-To: <408341@nixpkgs.nixlore.dev>
References: <408341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408341#issuecomment-2889091969
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting. Looking at the source, it uses spinner from libadwaita:

https://gitlab.gnome.org/GNOME/gnome-software/-/blob/9f8ee751a2613902c425cb7b51cf31c1424fafb1/src/gs-updates-page.ui#L24

I can reproduce with `adwaita-1-demo`. The following is logged to console:

```
(adwaita-1-demo:157224): Gtk-WARNING **: 18:41:28.251: Could not load image '___object_4___
            ': Error opening file /home/jtojnar/Projects/nixpkgs/___object_4___
            : No such file or directory
```

I have already seen that warning when testing GNOME 48 but at the time, I was not able to pair it with any defect so I decided to ignore it for the time being.
