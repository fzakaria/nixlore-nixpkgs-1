From: "Ladas552" <Ladas552@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [egl, nvidia] `osu-lazer` returns `libEGL warning: egl: failed to create dri2 screen`
Date: Wed, 05 Feb 2025 14:43:47 +0000
Message-ID: <372135.c2637051416@nixpkgs.nixlore.dev>
In-Reply-To: <372135@nixpkgs.nixlore.dev>
References: <372135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372135#issuecomment-2637051416
X-GitHub-Login: Ladas552
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also face the problem that `osu-lazer-bin` package stopped using my nvidia card. From checking nixos-generations, I concluded that my local generations build after 30th of January face the issue, while generations before that work normally.

So I used nix-diff to check what derivations are different and found following output using this command:

`nix run nixpkgs#nix-diff $(nix-store -qd system-16-link system-17-link)`
system-16-link = Works
system-17-link = Doesn't work

output:

```diff
      • The input derivation named `osu-lazer-bin-2025.118.3` differs
        - /nix/store/9lcyfpb53i5j82qaw67ck944y04ss6l9-osu-lazer-bin-2025.118.3.drv:{out}
        + /nix/store/q9p16maas7h5kkj3fqg1lwd4fan96ax1-osu-lazer-bin-2025.118.3.drv:{out}
        • The input derivation named `osu-lazer-bin-2025.118.3-bwrap` differs
          - /nix/store/x1h5cwib300fv03aqxg7piglcxdxj3dq-osu-lazer-bin-2025.118.3-bwrap.drv:{out}
          + /nix/store/rydkyr43abin9l5js498315qfjipd72b-osu-lazer-bin-2025.118.3-bwrap.drv:{out}
          • The input derivation named `osu-lazer-bin-2025.118.3-fhsenv-rootfs` differs
            - /nix/store/0szd0cl6qhlpsvgswl4qhifnli759s69-osu-lazer-bin-2025.118.3-fhsenv-rootfs.drv:{out}
            + /nix/store/53p14cjarpp57s8l52iysfrq2f0wj7ny-osu-lazer-bin-2025.118.3-fhsenv-rootfs.drv:{out}
            • The set of input derivation names do not match:
                - SDL-1.2.15
                - SDL_image-1.2.12
                - SDL_mixer-1.2.12
                - SDL_ttf-2.0.11
            • The environments do not match:
```

I think osu-lazer uses different sdl, but need to check on that.
