From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "pinentry: drop gtk2"
Date: Mon, 25 Dec 2023 21:27:13 +0000
Message-ID: <276143.c1869122153@nixpkgs.nixlore.dev>
In-Reply-To: <276143@nixpkgs.nixlore.dev>
References: <276143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276143#issuecomment-1869122153
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this also affects `programs.gnupg.agent.pinentryFlavor`, which mentions `gtk2` as a valid option. (Actually, also the code itself handles `gtk2` as a valid option, only the type check throws this error:
```
      type = types.nullOr (types.enum pkgs.pinentry.flavors);
```
(I may look at outdated code, I have `nixos-unstable` checked out here, but then, the `pinentry` change is alsready on `unstable`).

EDIT: Actually, there seem to be more problems with `programs.gnupg.agent.pinentryFlavor` because it mentions `ncurses` and `curses`, and I think only the last one is a valid option.
