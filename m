From: "joshheinrichs-shopify" <joshheinrichs-shopify@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: fix passing arg to cli on darwin
Date: Thu, 10 Apr 2025 20:28:02 +0000
Message-ID: <397798.c2795086542@nixpkgs.nixlore.dev>
In-Reply-To: <397798@nixpkgs.nixlore.dev>
References: <397798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397798#issuecomment-2795086542
X-GitHub-Login: joshheinrichs-shopify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you! Can you tell me how you tested this?

If I try to run `cursor -h` off nixpkgs-unstable, e.g.
```
$ NIXPKGS_ALLOW_UNFREE=1 nix-shell -p code-cursor
$ cursor -h
```
it currently boots the app.

If I try to run `cursor -h` off this change, e.g.
```
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A code-cursor .
$ ./result/bin/cursor -h
```
it now prints the help text. Doing other stuff like running `./results/bin/cursor .` and then running `ps`, I can see it's booting the correct cursor, i.e. not the one I have installed into `/Applications/Cursor.app`.
