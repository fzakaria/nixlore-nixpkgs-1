From: "borisoid" <borisoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zenity - Gdk-Message: 17:02:38.640: Error 71 (Protocol error) dispatching to Wayland display.
Date: Tue, 03 Dec 2024 23:36:45 +0000
Message-ID: <358827.c2515806581@nixpkgs.nixlore.dev>
In-Reply-To: <358827@nixpkgs.nixlore.dev>
References: <358827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358827#issuecomment-2515806581
X-GitHub-Login: borisoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on plasma 6 wayland. And I also get `Gdk-Message: 02:04:07.952: Error 71 (Protocol error) dispatching to Wayland display.` for a number of gtk packages. Namely:
- `ghex`
- `gnome-clocks`
- `ascii-draw`
- And also `system-monitoring-center` (archived and not in nixpkgs) that I packaged myself.

All of them worked on 24.05, but now they print the error from above.
Workaround that worked for me is `GDK_BACKEND=x11 gnome-clocks`.
`GSK_RENDERER=gl gnome-clocks` also works but messes up cursor scale.

---
`nix-shell -p nix-info --run "nix-info -m"`
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241202.f9f0d5c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/45bzbkwnyb6nikgc7jkrn7vjibhy4xhk-source`
