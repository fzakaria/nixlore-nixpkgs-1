From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gradience_0.4.1_=E2=86=92_0.8.0-beta1?=
Date: Sun, 26 Nov 2023 15:58:59 +0000
Message-ID: <270074.c1826820993@nixpkgs.nixlore.dev>
In-Reply-To: <270074@nixpkgs.nixlore.dev>
References: <270074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270074#issuecomment-1826820993
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, for now I have it available here if u need it: `nix run github:surfaceflinger/flake#gradience`

I had to patch out shell theme switching because it didn't work with my GNOME. `gsettings list-schemas` for some reason doesn't list schemas related to my extensions - idk why. "Patch" is here: https://github.com/GradienceTeam/Gradience/blob/main/gradience/backend/theming/shell.py
I also made [the package](https://github.com/surfaceflinger/flake/blob/master/packages/gradience/default.nix) a bit simpler in comparison to [what's in nixpkgs](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/misc/gradience/default.nix#L78)

Also, as of today, current main branch of Gradience still doesn't theme latest GTK4/Libadwaita/adw-gtk3 properly. So if you just want to change Adwaita accent color, put eg. this into ur `.config/gtk-{3.0,4.0}/gtk.css`

```
@define-color accent_color #e8cbe0;
@define-color accent_bg_color #a86487;
```
