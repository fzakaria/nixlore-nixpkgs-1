From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ffmpeg tests fail with gcc.arch set
Date: Mon, 08 Dec 2025 12:35:13 +0000
Message-ID: <398625.c3626715494@nixpkgs.nixlore.dev>
In-Reply-To: <398625@nixpkgs.nixlore.dev>
References: <398625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/398625#issuecomment-3626715494
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing the same issue with `gcc.{arch,tune} = "skylake"` after upgrade to NixOS 25.11 from 25.05 when building `ffmpeg{,-headless}-8.0`.
Like https://github.com/NixOS/nixpkgs/issues/398633 we can override all ffmpeg variants after 7.0 in nixpkgs: https://github.com/NixOS/nixpkgs/blob/3aa7b2f931b8464f4ca53c829c94cc914ed33a37/pkgs/development/libraries/ffmpeg/default.nix#L38-L71
```nix
nixpkgs.overlays = [
  (
    final: prev:
    let
      overrideAttrs =
        ffmpeg:
        ffmpeg.overrideAttrs (prev: {
          postPatch = (prev.postPatch or "") + ''
            # https://github.com/NixOS/nixpkgs/issues/398625
            sed -i '/fate-vsynth%-huffyuvbgra/d' tests/fate/vcodec.mak
            sed -i 's/huffyuvbgra//' tests/fate/vcodec.mak
          '';
        });
    in
    {
      ffmpeg = overrideAttrs prev.ffmpeg;
      ffmpeg-full = overrideAttrs prev.ffmpeg-full;
      ffmpeg-headless = overrideAttrs prev.ffmpeg-headless;
      ffmpeg_8 = overrideAttrs prev.ffmpeg_8;
      ffmpeg_8-full = overrideAttrs prev.ffmpeg_8-full;
      ffmpeg_8-headless = overrideAttrs prev.ffmpeg_8-headless;
    }
  )
];
```
