From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: set `ELECTRON_OZONE_PLATFORM_HINT` to x11
Date: Sat, 14 Jun 2025 09:16:13 +0000
Message-ID: <415889.c2972529110@nixpkgs.nixlore.dev>
In-Reply-To: <415889@nixpkgs.nixlore.dev>
References: <415889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415889#issuecomment-2972529110
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShyAssassin apologies for the late reply, life got in the way.
I've tried the following (on my Wayland/AMD system):

- Running `ELECTRON_OZONE_PLATFORM_HINT=auto miru` = `miru` does NOT launch
- Running `ELECTRON_OZONE_PLATFORM_HINT=x11 miru` = `miru` launches

I have also managed to run a few tests on a Razer Blade laptop (same GNOME/Wayland config, but on a NVIDIA RTX20xx):
- Running `ELECTRON_OZONE_PLATFORM_HINT=auto miru` = `miru` does NOT launch
- Running `ELECTRON_OZONE_PLATFORM_HINT=x11 miru` = `miru` launches

Running `xprop` on both systems revealed that the application is launched via `XWayland`, so that flag is needed indeed.
I thought it was running natively on Wayland, but it was just falling back to XWayland in both cases, hence my confusion.

Thanks for the PR!
