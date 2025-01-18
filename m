From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schismtracker: 20240809 -> 20241226
Date: Sat, 18 Jan 2025 18:54:45 +0000
Message-ID: <374726.c2599840209@nixpkgs.nixlore.dev>
In-Reply-To: <374726@nixpkgs.nixlore.dev>
References: <374726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374726#issuecomment-2599840209
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix the above, please revamp `configureFlags` as follows:

```nix
  configureFlags =
    [ 
      (lib.enableFeature true "dependency-tracking")
      (lib.withFeature true "sdl2")
      (lib.enableFeature true "sdl2-linking")
    ]     
    ++ lib.optionals stdenv.hostPlatform.isLinux [
      (lib.withFeature true "alsa")
      (lib.enableFeature true "alsa-linking")
    ]     
    ++ lib.optionals stdenv.hostPlatform.isDarwin [
      (lib.enableFeature false "sdltest")
    ];
```
