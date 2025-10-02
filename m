From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document: The behavior of `NIXOS_OZONE_WL` is a bit unnatural and undocumented
Date: Thu, 02 Oct 2025 14:18:16 +0000
Message-ID: <291051.c3361436312@nixpkgs.nixlore.dev>
In-Reply-To: <291051@nixpkgs.nixlore.dev>
References: <291051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291051#issuecomment-3361436312
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`WAYLAND_DISPLAY` should automatically be set/exported to your env variables by your compositor.
You can check this with `env | grep -i "wayland_display"`, which will usually be `WAYLAND_DISPLAY=wayland-0`.

Presumably, the checking for this env variable being set is done so that if you launch into an X11 session with your config but have `NIXOS_OZONE_WL=1`, you don't have applications erroneously trying to launch with Wayland context.
