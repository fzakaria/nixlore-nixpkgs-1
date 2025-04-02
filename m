From: "adam-tj" <adam-tj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jellyfin-mpv-shim: SVP intergration failed
Date: Wed, 02 Apr 2025 21:35:10 +0000
Message-ID: <393159.c2773793350@nixpkgs.nixlore.dev>
In-Reply-To: <393159@nixpkgs.nixlore.dev>
References: <393159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393159#issuecomment-2773793350
X-GitHub-Login: adam-tj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try `jellyfin-mpv-shim.override { mpv = pkgs.svp.mpv; }`?
>
> There are some modifications to the MPV in SVP in order to make it work.

This unfortunately does not work. Using mpv normally from the terminal works (ie I don't think it uses the one provided by SVP) and I have it installed as such:
`(mpv-unwrapped.wrapper { mpv = mpv-unwrapped.override { vapoursynthSupport = true; }; youtubeSupport = true; })`.

I also tried some other weird things like:
`( jellyfin-mpv-shim.override { mpv = mpv-unwrapped.override { vapoursynthSupport = true; }; youtubeSupport = true; } )`
`( jellyfin-mpv-shim.override { mpv = pkgs.mpv-unwrapped.override { vapoursynthSupport = true; }; youtubeSupport = true; } )`
`( jellyfin-mpv-shim.override { mpv = mpv-unwrapped.wrapper { mpv = mpv-unwrapped.override { vapoursynthSupport = true; }; youtubeSupport = true; }; })`

Whenever I manage to get it built (including your suggested solution) I get this error when trying to run jellyfin-mpv-shim through the terminal:
```
Traceback (most recent call last):
  File "/nix/store/mfjb0asgnvd1y7dl4mkhffg9m2898rly-jellyfin-mpv-shim-2.8.0/bin/.jellyfin-mpv-shim-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/mfjb0asgnvd1y7dl4mkhffg9m2898rly-jellyfin-mpv-shim-2.8.0/lib/python3.12/site-packages/jellyfin_mpv_shim/mpv_shim.py", line 71, in main
    from .player import playerManager
  File "/nix/store/mfjb0asgnvd1y7dl4mkhffg9m2898rly-jellyfin-mpv-shim-2.8.0/lib/python3.12/site-packages/jellyfin_mpv_shim/player.py", line 42, in <module>
    import mpv
ModuleNotFoundError: No module named 'mpv'

```
I think the problem might lie in that vapoursynth isn't enabled by default in mpv on NixOS (unlike many other dists).
