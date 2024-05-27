From: "M1N0RM1N3R" <M1N0RM1N3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osu-lazer-bin-2024.521.2 fails to launch; "No usable renderer was found!" error in logs
Date: Mon, 27 May 2024 17:42:53 +0000
Message-ID: <315127.c2133875662@nixpkgs.nixlore.dev>
In-Reply-To: <315127@nixpkgs.nixlore.dev>
References: <315127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315127#issuecomment-2133875662
X-GitHub-Login: M1N0RM1N3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(re: @gepbird)
> Main error seems to be `SDL error log [debug]: Couldn't find matching GLX visual`.
> 
> @M1N0RM1N3R Have you properly set up graphics drivers on Pop!_OS? Please show the output of `glxinfo` (`nix run nixpkgs#glxinfo`).
```console
~ via 🐍 v3.10.12 
nu ❯ nix run nixpkgs#glxinfo
name of display: :1
Error: couldn't find RGB GLX visual or fbconfig
```
I've done some Googling, and all I could find was either extremely old (I'm talking over a decade), for the complete wrong distro "family" (think Debian/Arch/Fedora/etc), or had no answers at all. I'm not sure what to do.
I suppose I can still get away with just running the AppImage semi-directly for now, using a shell script to set some env vars to make it use the dGPU instead of the iGPU for a decent framerate.
