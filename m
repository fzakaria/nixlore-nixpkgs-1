From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/cosmic: init; nixos/cosmic-greeter: init
Date: Mon, 13 Nov 2023 01:31:02 +0000
Message-ID: <267099.c1807346299@nixpkgs.nixlore.dev>
In-Reply-To: <267099@nixpkgs.nixlore.dev>
References: <267099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267099#issuecomment-1807346299
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it be better to place this project in `nixos/modules/services/desktops/`? From all I can tell, Cosmic is not a X11 desktop, nor does it have X11 support (other than xwayland)?

This directory has nothing to do with X11 any longer and Wayland-only desktop environments also exist in that directory. It's just as misnamed as `services.xserver.*` at this point, which all have to do with anything graphical (X11 or not)

The `nixos/modules/services/desktops` directory is for desktop services, not desktop environments, and would be an inappropriate place to put it (though I will admit that directory is also poorly named)

> I do think that maybe there should be a `nixos/modules/services/desktops/wayland` or `nixos/modules/services/wayland/desktops/` just so that when there is another protocol or something that comes out that we have a structure to separate it as we have done with X11 sofar.

Honestly we should probably just make it one `graphical` directory/option namespace instead of `x11`/`xserver`. Feel free to propose that for NixOS though! It's just a bigger discussion than this PR
