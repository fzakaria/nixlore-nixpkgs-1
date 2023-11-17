From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lapce: 0.2.8 -> 0.3.1
Date: Fri, 17 Nov 2023 19:03:36 +0000
Message-ID: <264957.c1816940877@nixpkgs.nixlore.dev>
In-Reply-To: <264957@nixpkgs.nixlore.dev>
References: <264957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264957#issuecomment-1816940877
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This kludge was enough to launch lapce v0.3 [1] for me:

```
LD_LIBRARY_PATH=/nix/store/mjyg3yw97dnp1cxx6siy360hlpj0d2pw-wayland-1.22.0/lib:/nix/store/1ln0k3virilh6f30gy5g26hpxy9dcc5z-libxkbcommon-1.5.0/lib:$LD_LIBRARY_PATH lapce
```

The paths came from `pkg-config --libs wayland-client xkbcommon`

~~Unfortunately, Lapce v0.3 is unusable for me, it's pegging the CPU to 100% a lot. Don't get your hopes up quite yet~~ (EDIT: nevermind, the *debug mode* is slow but release seems fine) 


[1]: Built from a trivial flake, https://github.com/oxalica/rust-overlay for latest Rust and

```
	  nativeBuildInputs = with pkgs; [
	    pkg-config
	    python3
	  ];
          buildInputs = with pkgs; [
	    xorg.libxcb
	    wayland
	    libxkbcommon
          ];
```

(The python3 dep is because lapce via the `clipboard` crate is stuck on an old xcb that still needs python to build)
