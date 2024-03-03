From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flameshot is broken on wlroots-based compositors because USE_WAYLAND_GRIM is not set.
Date: Sun, 03 Mar 2024 00:24:52 +0000
Message-ID: <292700.c1974953531@nixpkgs.nixlore.dev>
In-Reply-To: <292700@nixpkgs.nixlore.dev>
References: <292700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292700#issuecomment-1974953531
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that this flag is not yet available in a release.  To use it, I created the following package override:
```console
  flameshotGrim = pkgs.flameshot.overrideAttrs (oldAttrs: {
    src = pkgs.fetchFromGitHub {
      owner = "flameshot-org";
      repo = "flameshot";
      rev = "3d21e4967b68e9ce80fb2238857aa1bf12c7b905";
      sha256 = "sha256-OLRtF/yjHDN+sIbgilBZ6sBZ3FO6K533kFC1L2peugc=";
    };
    cmakeFlags = [
      "-DUSE_WAYLAND_CLIPBOARD=1"
      "-DUSE_WAYLAND_GRIM=1"
    ];
    buildInputs = oldAttrs.buildInputs ++ [ pkgs.libsForQt5.kguiaddons ];
  });
```

and now flameshot works!

For home-manager I also added the following:

```console
services.flameshot = {
  enable = true;
  package = flameshotGrim;
};
```
