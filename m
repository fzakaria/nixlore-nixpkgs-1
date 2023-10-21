From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: enable gstreamer-good support
Date: Sat, 21 Oct 2023 06:27:19 +0000
Message-ID: <261305.c1773691920@nixpkgs.nixlore.dev>
In-Reply-To: <261305@nixpkgs.nixlore.dev>
References: <261305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261305#issuecomment-1773691920
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fractal-next` builds for me on master. as mentioned, it's lengthy: about 2 hours on a mid-range desktop, because rustc uses only a single core when linking it. you can rebuild it in about 5 minutes using an overlay like this:

```nix
nixpkgs.overlays = [(self: super: {
  fractal-next = super.fractal-next.override (upstream:
    nativeBuildInputs = upstream.nativeBuildInputs ++ [
      git  # only necessary when profile is development or hack
    ];

    mesonFlags = upstream.mesonFlags ++ [
      # profile: default, beta, development, hack.
      # - default causes a 2hr+ build, 98% of that being `rustc fractal` using a single core
      # - development has the same problem
      # - hack brings the build down to ~5 minutes, because it doesn't pass --release to cargo
      #   - it still has rustc using only ~4 cores typical
      "-Dprofile=hack"
    ];
  );
})]
```
