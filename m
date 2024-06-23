From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roc-toolkit: 0.3.0 -> 0.4.0
Date: Sun, 23 Jun 2024 20:03:37 +0000
Message-ID: <320870.c2185309052@nixpkgs.nixlore.dev>
In-Reply-To: <320870@nixpkgs.nixlore.dev>
References: <320870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320870#issuecomment-2185309052
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to test with:

```nix
  nixpkgs.overlays = [.
    (final: prev: {
      pipewire = prev.pipewire.overrideAttrs (old: {
        patches = (old.patches or []) ++ [
          (prev.fetchpatch {
            url = "https://gitlab.freedesktop.org/pipewire/pipewire/-/merge_requests/2048.patch";
            hash = "sha256-UQTWnw2fJ8Sx+eMaUmbJEFopV3HPr63v4xVtk0z3/xM=";
          })
        ];
      });
    }).
  ];
```

but it's a big rebuild so maybe I can tell you if it works in the morning.
