From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: include the systemd user unit
Date: Sat, 28 Sep 2024 13:24:28 +0000
Message-ID: <340874.c2380639066@nixpkgs.nixlore.dev>
In-Reply-To: <340874@nixpkgs.nixlore.dev>
References: <340874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340874#issuecomment-2380639066
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does not include an unneeded `systemd` input to the nix expression

Well now build fails with:

```sh
Run-time dependency systemd found: NO (tried pkgconfig)
meson.build:112:10: ERROR: Dependency "systemd" not found, tried pkgconfig
```

So maybe it wasn't that unneeded after all :p

---

For context, I disable support for all the modules I don't use:

```nix
pkgs.waybar.override {
  cavaSupport = false;
  evdevSupport = false;
  experimentalPatches = false;
  hyprlandSupport = false;
  inputSupport = false;
  jackSupport = false;
  mpdSupport = false;
  mprisSupport = false;
  pulseSupport = false;
  sndioSupport = false;
  swaySupport = false;
  traySupport = false;
  udevSupport = false;
  upowerSupport = false;
};
```

I guess most people don't do this, and that's why the build failure wasn't caught.
