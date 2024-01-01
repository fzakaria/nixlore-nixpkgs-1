From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix waylandSupported=false to actually disable wayland
Date: Mon, 01 Jan 2024 16:34:47 +0000
Message-ID: <277807.c1873392734@nixpkgs.nixlore.dev>
In-Reply-To: <277807@nixpkgs.nixlore.dev>
References: <277807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277807#issuecomment-1873392734
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> choose rendering backends for (GUI) **frameworks** such as `gtk` and `Qt` should IMHO mean that we can opt out of the backends at the granularity level that is supported by the build configuration

I disagree. Unless there is a compelling use case, the added complexity is not worth it IMO.

> This is needed for things to work in `noXlibs = true` envs, which is a valid use case.
> 
> I suspect there are quite many packages that have a single code-base for client and server use (in my case `calibre`), that are intended for optional headless usage but based on `Qt` or `gtk`, since these are frameworks doing more than just UI stuff. This is needed for things to work in noXlibs = true envs, which is a valid use case.

I am not familiar with the internal organization of Qt frameworks but at least for GNOME platform, there is a strict separation between GUI in GTK and non-graphical code in GLib, GObject and Gio libraries. So if a program supports a headless use, it would be possible to build it without GTK.
