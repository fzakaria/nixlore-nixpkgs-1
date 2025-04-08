From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: valgrind fails to build on macOS
Date: Tue, 08 Apr 2025 16:30:16 +0000
Message-ID: <394843.c2787024933@nixpkgs.nixlore.dev>
In-Reply-To: <394843@nixpkgs.nixlore.dev>
References: <394843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394843#issuecomment-2787024933
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If i saw it correct the dependency chain that pulls valgrind should be for linux systems

portfolio -> webkitgtk_4_0 -> gst-plugins-pad -> openal-soft -> pipewire  and pipewire depends on valgrind for some tests.

```
❯ nix why-depends --all --precise --derivation nixpkgs#portfolio nixpkgs#valgrind.out
/nix/store/39gavga0wfs0919qwci1k7lcqskacnyw-PortfolioPerformance-0.74.2.drv
└───/: …21.6.drv",["out"]),("/nix/store/6cwiybgq4lzf64idrv10rg56vrmpdfmx-webkitgtk-2.48.0+abi=4.0.drv",[…
    → /nix/store/6cwiybgq4lzf64idrv10rg56vrmpdfmx-webkitgtk-2.48.0+abi=4.0.drv
    └───/: …-3.1.drv",["out"]),("/nix/store/hm36zwwr5dmyvx47v92xzz0xv9skvc0l-gst-plugins-bad-1.24.10.drv",["…
        → /nix/store/hm36zwwr5dmyvx47v92xzz0xv9skvc0l-gst-plugins-bad-1.24.10.drv
        └───/: …4.40.drv",["dev"]),("/nix/store/0hxfl91x59r4930agxrci344mpypxn1n-openal-soft-1.23.1.drv",["out"]…
            → /nix/store/0hxfl91x59r4930agxrci344mpypxn1n-openal-soft-1.23.1.drv
            └───/: …31.5.drv",["out"]),("/nix/store/x0j879a602rszj5gmjr2vkk4kq24wm2r-pipewire-1.4.1.drv",["dev"]),("…
                → /nix/store/x0j879a602rszj5gmjr2vkk4kq24wm2r-pipewire-1.4.1.drv
                └───/: …inux.drv",["out"]),("/nix/store/y46xawma9z9k55i79kx7z59lkhi6ri3j-valgrind-3.24.0.drv",["dev"]),(…
                    → /nix/store/y46xawma9z9k55i79kx7z59lkhi6ri3j-valgrind-3.24.0.drv

```


What confuses me according openal-soft, pipewire support should [be disabled on darwin](https://github.com/NixOS/nixpkgs/blob/063dece00c5a77e4a0ea24e5e5a5bd75232806f8/pkgs/development/libraries/openal-soft/default.nix#L12).
So i am not sure where the valgrind dependency is pulled by.

Via which exact trasistent dependency we are pulling valgrind on darwin?

Is there a way to check that for a foreign system?
