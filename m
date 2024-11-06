From: "LupertEverett" <LupertEverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surreal-engine: init at 2024-11-08
Date: Wed, 06 Nov 2024 06:24:53 +0000
Message-ID: <337069.c2458812859@nixpkgs.nixlore.dev>
In-Reply-To: <337069@nixpkgs.nixlore.dev>
References: <337069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337069#issuecomment-2458812859
X-GitHub-Login: LupertEverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If windowing system selection is done at compile-time and this is expected for now(?), then we should control Wayland support via a switch in the derivation.

Windowing system selection is controllable with the `ZWIDGET_DISPLAY_BACKEND` environment variable. ZWidget here being the in-house GUI toolkit Surreal Engine uses.

`ZWIDGET_DISPLAY_BACKEND=[Wayland/X11/SDL2]`

Note that Surreal Engine main window (not the launcher) will force the SDL2 backend regardless of the option picked.

> Note that it paints outside of the window frame here, dunno if that's possibly an issue with the compositor.

Does your compositor support server side decorations? ZWidget tries to use em when available. I haven't really tested it without SSDs.

I'll admit that, as the guy who wrote the code for it, the Wayland backend is pretty buggy atm, mostly due to the lack of knowledge and experience on my part.
