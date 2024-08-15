From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rendering crashing in kdenlive (again)
Date: Thu, 15 Aug 2024 13:02:25 +0000
Message-ID: <329747.c2291227924@nixpkgs.nixlore.dev>
In-Reply-To: <329747@nixpkgs.nixlore.dev>
References: <329747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329747#issuecomment-2291227924
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. Actually, I think that I figured out, what the problem is.

It seems that `kdenlive` actually saves some `/nix/store` paths in `~/.config/kdenliverc`. For example, my `kdenliverc` had the following lines:
```ini
[env]
kdenliverendererpath[$e]=/nix/store/zsg7w54bzy6j3k1b0nadrnv3m6grjy68-kdenlive-23.08.4/bin/kdenlive_render
mltpath[$e]=/nix/store/dl6i2zjfb1ahq4vjq6apyn8plkbqnpyp-mlt-7.22.0/share/mlt-7/profiles

[unmanaged]
validated_luts=/nix/store/2ay7r1j5i4asgdb63hydlz6zhr4fjdhw-kdenlive-24.05.1/share/kdenlive/luts/BLUE_TINT.cube,/nix/store/2ay7r1j5i4asgdb63hydlz6zhr4fjdhw-kdenlive-24.05.1/share/kdenlive/luts/TEAL_ORANGE.cube,/nix/store/2ay7r1j5i4asgdb63hydlz6zhr4fjdhw-kdenlive-24.05.1/share/kdenlive/luts/GREEN_TINT.cube,/nix/store/2ay7r1j5i4asgdb63hydlz6zhr4fjdhw-kdenlive-24.05.1/share/kdenlive/luts/CINEMATIC.cube,/run/current-system/sw/share/kdenlive/luts/BLUE_TINT.cube,/run/current-system/sw/share/kdenlive/luts/TEAL_ORANGE.cube,/run/current-system/sw/share/kdenlive/luts/GREEN_TINT.cube,/run/current-system/sw/share/kdenlive/luts/CINEMATIC.cube
```

Deleting the `kdenliverendererpath` line fixes the issue, but then `kdenlive` adds it back again with the new path, so it will almost certainly eventually break again.

I am honestly not sure, why does `kdenlive` do this, but we should probably either patch this behavior or report it upstream.
