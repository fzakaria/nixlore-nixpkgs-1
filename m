From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: drop dependency on SDL
Date: Wed, 19 Mar 2025 09:23:31 +0000
Message-ID: <391226.c2735870779@nixpkgs.nixlore.dev>
In-Reply-To: <391226@nixpkgs.nixlore.dev>
References: <391226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391226#issuecomment-2735870779
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~ ❯ nix why-depends --precise nixpkgs#vlc nixpkgs#SDL
/nix/store/x05jlak2q1zmq9kq1imjl1y22fz518b1-vlc-3.0.21
└───lib/vlc/plugins/codec/libsdl_image_plugin.so: …SDL_image-1.2.12/lib:/nix/store/9r281x8p7myrvfrk4khamx45w52487lw-SDL-1.2.15/lib:/nix/store/cmpyg…
    → /nix/store/9r281x8p7myrvfrk4khamx45w52487lw-SDL-1.2.15
```

This PR is not completely without side effects: it seems to stop the lib/vlc/plugins/codec/libsdl_image_plugin.so plugin from building. But that does not exactly seem relevant.
