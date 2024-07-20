From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Linux, x86_64] Deno crashes when using npm package (libstdc++.so.6: cannot open shared object file)
Date: Sat, 20 Jul 2024 14:43:54 +0000
Message-ID: <328668.c2241172304@nixpkgs.nixlore.dev>
In-Reply-To: <328668@nixpkgs.nixlore.dev>
References: <328668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328668#issuecomment-2241172304
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. On nixos there is no /usr/lib dynamic libraries to pick up, that's not specific to the deno package in nixpkgs.

Because that `.node` file is dynamically linked it wont work unless you either patch it or provide it the dynamic path it wants via an FHS env, nix-alien, or something similar.

The easiest test would just to throw `steam-run` in front of your command.
That wraps around any command you give it and runs it in a more typical linux filestructure (FHS) so the program can find libs.
