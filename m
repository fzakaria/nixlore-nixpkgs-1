From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: set `ELECTRON_OZONE_PLATFORM_HINT` to x11
Date: Wed, 11 Jun 2025 22:04:00 +0000
Message-ID: <415889.c2964409419@nixpkgs.nixlore.dev>
In-Reply-To: <415889@nixpkgs.nixlore.dev>
References: <415889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415889#issuecomment-2964409419
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShyAssassin  I'm not able to reproduce this - I'm on GNOME running Wayland, and the application runs correctly (?).

![image](https://github.com/user-attachments/assets/8b956c66-5911-440d-823b-1ab6802c2afc)

I would also suggest to use the standard the other derivations use, i.e. wrapping the program and pass hints to Electron if `NIXOS_OZONE_WL` is set.

```nix
wrapProgram $out/bin/${pname} \
  --add-flags "\${NIXOS_OZONE_WL:+\${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
```

This seems to work with most Electron apps, I think it should work for "miru" too.
