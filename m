From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osu-lazer-bin-2024.521.2 fails to launch; "No usable renderer was found!" error in logs
Date: Mon, 27 May 2024 21:06:10 +0000
Message-ID: <315127.c2134046951@nixpkgs.nixlore.dev>
In-Reply-To: <315127@nixpkgs.nixlore.dev>
References: <315127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315127#issuecomment-2134046951
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just look at the [NixOS wiki for OpenGL](https://nixos.wiki/wiki/OpenGL), and they mention this exact issue on the bottom, but I'm pretty sure that solution only works on NixOS.
For Non-NixOS however, try these: https://nixos.wiki/wiki/Nixpkgs_with_OpenGL_on_non-NixOS.

A quick fix may be running `glxinfo` (and `osu!`) installed with Nix using this environment variable: `LD_LIBRARY_PATH="/run/opengl-driver/lib:/run/opengl-driver-32/lib";`.
