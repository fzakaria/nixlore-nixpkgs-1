From: "ProfiGMan" <ProfiGMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flameshot is broken on wlroots-based compositors because USE_WAYLAND_GRIM is not set.
Date: Wed, 20 Nov 2024 20:54:10 +0000
Message-ID: <292700.c2489523505@nixpkgs.nixlore.dev>
In-Reply-To: <292700@nixpkgs.nixlore.dev>
References: <292700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292700#issuecomment-2489523505
X-GitHub-Login: ProfiGMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It turns out that this flag is not yet available in a release. To use it, I created the following package override:

Or you can use an overlay:
```
final: prev: {
  flameshot = prev.flameshot.overrideAttrs (previousAttrs: {
    cmakeFlags = [
      "-DUSE_WAYLAND_CLIPBOARD=1"
      "-DUSE_WAYLAND_GRIM=1"
    ];
    buildInputs = previousAttrs.buildInputs ++ [ final.libsForQt5.kguiaddons ];
  });
}
```
**(Don't forget to add Grim to your environment!)**

If you're a newb like I was just two days ago, [here](https://nixos-and-flakes.thiscute.world/nixpkgs/overlays)'s how to add overlays to your configuration.
