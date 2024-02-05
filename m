From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Mon, 05 Feb 2024 16:47:27 +0000
Message-ID: <285233.c1927445510@nixpkgs.nixlore.dev>
In-Reply-To: <285233@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#issuecomment-1927445510
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I also misled us here on `lockfile` being in `lockfileProgs`. In my defense, grepping nixpkgs mislead me (and lockfileProgs wasn't building on macOS for me to verify):

https://github.com/NixOS/nixpkgs/blob/e1f44e9de57a205819e09413189452aeec4b801c/pkgs/tools/system/logcheck/default.nix#L22

In the process of pulling together a PR that does get lockfileProgs building (#286524), though, I realize it doesn't have a `lockfile` executable.

It looks like procmail has one (though it also doesn't build on macOS atm; will try to look at that later), but the underlying code in xdg-screensaver does have a fallback, ~~so maybe it's best to just go back to keeping `$lockfile_command` and let it use the fallback...~~

Edit: oh, duh; procmail is already included here (I was wondering how it built...). I think this means that `lockfileProgs` is just superfluous here. You might be able to confirm by grepping the output of a Linux build to confirm `lockfile-progs` doesn't appear in it?
