From: "jcelerier" <jcelerier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ossia-score: init at 3.2.3
Date: Sun, 30 Jun 2024 13:15:26 +0000
Message-ID: <315409.c2198560189@nixpkgs.nixlore.dev>
In-Reply-To: <315409@nixpkgs.nixlore.dev>
References: <315409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315409#issuecomment-2198560189
X-GitHub-Login: jcelerier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm at loss, I've tried adding the following but strace still does not show dlopen going to look into the pipewire lib folder. pipewire is present in RUNPATH when I inspect the binary through readelf: 

```
(RUNPATH)            Library runpath: [/nix/store/f4ywrfccsr68b48dv5zwmsfrnxsxdpbh-libsndfile-1.2.2/lib:/nix/store/yi30pd131302wivzrsywjr5sbydi4x1x-lilv-0.24.24/lib:/nix/store/h3kk9izdaxy9xaxkasvkvvjhp3mws1ra-suil-0.10.6/lib:/nix/store/dbwp0scbb0rk78m636sb7cvycz8xzgyh-glibc-2.39-52/lib:/nix/store/crs0mhrx12zlwwcdijqw3ij9scl55hfr-pipewire-1.0.7/lib]
```

```nix
  runtimeDependencies = [
    alsa-lib
    avahi
    avahi-compat
    bluez
    fftw
    libjack2
    lilv
    pipewire
    udev
  ];
  
  postFixup = ''
    score_bin="$out/bin/ossia-score"
    oldrpath=$(patchelf --print-rpath "$score_bin")
    patchelf --set-rpath "$oldrpath:${lib.makeLibraryPath [ pipewire ]}" "$score_bin"
  '';

```
