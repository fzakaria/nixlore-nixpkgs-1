From: "florpe" <florpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.10-mistune
Date: Sun, 16 Feb 2025 10:19:33 +0000
Message-ID: <381110.c2661363125@nixpkgs.nixlore.dev>
In-Reply-To: <381110@nixpkgs.nixlore.dev>
References: <381110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381110#issuecomment-2661363125
X-GitHub-Login: florpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that mistune is pulled in via httpx and flasgger - for me it's ultimately a transitive dependency of swaymonad:
```
> nix why-depends /nix/store/8jpsvza9i47j7w4kn14xmrwfc1ivz0i1-home-manager-generation.drv /nix/store/kfm51mja2n1wprigbpg6f3298inhahyy-python3.10-mistune-3.1.0.drv

/nix/store/8jpsvza9i47j7w4kn14xmrwfc1ivz0i1-home-manager-generation.drv
└───/nix/store/8x1pnj8ax4pgkj3nhcmjq757q8dzl8lz-home-manager-path.drv
    └───/nix/store/1p8sl146xqz7phd2zpxxgac2xvchg04d-swaymonad-0.0.1.drv
        └───/nix/store/25ghn2sxspcjv6w5s899c27zzvpqpyc4-python3-3.10.16-env.drv
            └───/nix/store/plfllj0hlfz88zrfxv114xkyl0338nza-python3.10-i3ipc-2.2.1.drv
                └───/nix/store/mbj52mwivrryrld3yqjzvjr0k7m0gs19-python3.10-pytest-xvfb-3.0.0.drv
                    └───/nix/store/4dx5ynp4w9xqcrcplggb6br592sn47z2-python3.10-pyvirtualdisplay-3.0.drv
                        └───/nix/store/2g7wpa7iqs0y4mx9spy0405qccbk027k-python3.10-vncdo-1.2.0.drv
                            └───/nix/store/39hdz17qpxr9pw9n94hb2adgn5p3aj0l-python3.10-twisted-24.11.0.drv
                                └───/nix/store/2iwqpsr3c96gp255gzzmnwaijk2s088w-python3.10-httpx-0.28.1.drv
                                    └───/nix/store/914kmgl91dw7xm6hbhh4px2az3ff8w4b-python3.10-httpcore-1.0.7.drv
                                        └───/nix/store/npilqx2hswvgwhnxcnd8fwav9k6742l1-python3.10-pytest-httpbin-2.0.0.drv
                                            └───/nix/store/qaxnr7j65423wy3anzlypfi5mjhqs556-python3.10-httpbin-0.10.2.drv
                                                └───/nix/store/d00f16js75ak45s5zb2xbjllzj7d2qxm-python3.10-flasgger-0.9.7.1.drv
                                                    └───/nix/store/kfm51mja2n1wprigbpg6f3298inhahyy-python3.10-mistune-3.1.0.drv
```
Swaymonad is provided by this flake: https://github.com/nicolasavru/swaymonad/blob/master/flake.nix I'll open an issue to switch to `python3`, but fixing `mistune` itself (by adding the `typing-extensions` dependency, if I understand correctly) couldn't hurt, no? `httpx` is not exactly an obscure package, after all.
