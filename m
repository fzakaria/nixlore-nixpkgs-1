From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] budgiePlugins.budgie-media-player-applet: init at 1.0.0-unstable-2023-12-31
Date: Wed, 25 Oct 2023 20:14:21 +0000
Message-ID: <261152.c1779985696@nixpkgs.nixlore.dev>
In-Reply-To: <261152@nixpkgs.nixlore.dev>
References: <261152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261152#issuecomment-1779985696
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [master...FedericoSchonborn:nixpkgs:budgie-media-player-with-libpeas-fix-paths-patch](https://github.com/NixOS/nixpkgs/compare/master...FedericoSchonborn:nixpkgs:budgie-media-player-with-libpeas-fix-paths-patch)
> 
> It works, I didn't test anything else apart from Pluma and Eye of MATE plugins though.

That looks great at a glance. We definitely do not want to set `PYTHONPATH` in a wrapper in anything that can run other programs (which is basically anything).

The downside is that pygobject will be always pulled in, even when there are no Python plug-ins, like in GNOME Builder ≥ 45. But it is probably fine, when we are already pulling in libpython.

And it does not cover any other Python dependencies that the plug-ins might need. For that we will need to inject the directories to site directly in the plug-ins, similarly to how we do it in GNOME Shell extensions.

And we will probably need to do something similar with lgi to make it work with lua.
