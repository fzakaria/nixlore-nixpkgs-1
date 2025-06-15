From: "bclindner" <bclindner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: decent-sampler: cannot launch in REAPER due to missing library libnghttp2
Date: Sun, 15 Jun 2025 19:47:52 +0000
Message-ID: <416829.c2974661710@nixpkgs.nixlore.dev>
In-Reply-To: <416829@nixpkgs.nixlore.dev>
References: <416829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416829#issuecomment-2974661710
X-GitHub-Login: bclindner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gotcha, I figured. It's a pretty trivial PR to the reaper package, but think it's probably not good to just add random dependencies to DAW hosts to sate this one plugin's apparent missing link. I went ahead and sent a message to the Decent Sampler dev about it; for now I think it's best we wait for an upstream fix. In the meantime, here's the overlay I used to get it running in reaper, if anyone comes across this issue again.
```nix
final: prev: {
  reaper = prev.reaper.overrideAttrs (old: {
    # modified installPhase which adds libnghttp2 to the LD_LIBRARY_PATH
    installPhase = ''
        runHook preInstall

        HOME="$out/share" XDG_DATA_HOME="$out/share" ./install-reaper.sh \
          --install $out/opt \
          --integrate-user-desktop
        rm $out/opt/REAPER/uninstall-reaper.sh
        wrapProgram $out/opt/REAPER/reaper \
          --prefix LD_LIBRARY_PATH : "${
            lib.makeLibraryPath [
              pkgs.curl
              pkgs.lame
              pkgs.libxml2
              pkgs.ffmpeg
              pkgs.vlc
              pkgs.xdotool
              pkgs.libnghttp2
              pkgs.stdenv.cc.cc
            ]
          }"

        mkdir $out/bin
        ln -s $out/opt/REAPER/reaper $out/bin/

        runHook postInstall
      '';
  });
}
```
