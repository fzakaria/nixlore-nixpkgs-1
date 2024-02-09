From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frogmouth: use same xdg package as upstream
Date: Fri, 09 Feb 2024 00:52:51 +0000
Message-ID: <281901.c1935162328@nixpkgs.nixlore.dev>
In-Reply-To: <281901@nixpkgs.nixlore.dev>
References: <281901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281901#issuecomment-1935162328
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these changes don't make sense to me.  the python packages xdg and xdg-base-dirs are separate packages and if the upstream project wants to use the outdated xdg package, so be it.

i can remove the all of `postUnpack` and revert `xdg-base-dirs` to `xdg` (and remove the line in the pythonRelaxDeps) and package  builds and runs (well, starts, i didn't test further)

cc @philiptaron who might have a better take.

[edit] i think the xdg package was broken for a time around 23.11 ZHF. now that xdg is non-broken i think just using that package, as is used upstream, is the proper fix.
