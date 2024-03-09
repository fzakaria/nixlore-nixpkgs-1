From: "brprice" <brprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Firefox: 122.0.1 -> 123.0; 115.7.0esr -> 115.8.0esr
Date: Sat, 09 Mar 2024 15:46:39 +0000
Message-ID: <289987.c1986893230@nixpkgs.nixlore.dev>
In-Reply-To: <289987@nixpkgs.nixlore.dev>
References: <289987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289987#issuecomment-1986893230
X-GitHub-Login: brprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also affected by the "Firefox 123 cursor broken / not changing when hovering over links" issue. From that upstream bug report it seems like it is an issue with old-fashioned X11 cursors which I guess will only affect people not running a DE and who haven't customized cursor/icon theme.

I see the issue running uncustomized openbox, and have found one workaround is customizing my cursor, e.g. `nix build nixpkgs#vanilla-dmz && XCURSOR_PATH=$(readlink ./result)/share/icons/ XCURSOR_THEME=Vanilla-DMZ firefox`. (I'm sure there is a better method of doing this customization permanently, but not sure what it is.)

Some possibly helpful links:
- https://bugzilla.mozilla.org/show_bug.cgi?id=1876366 (the upstream bug already linked above)
- https://wiki.archlinux.org/title/Cursor_themes#Configuration
- https://github.com/NixOS/nixpkgs/issues/22652
- https://nixos.wiki/wiki/Cursor_Themes (only talks about home-manager)
