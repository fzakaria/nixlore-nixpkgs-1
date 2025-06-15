From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Towards better maintainer pings: Split up package sets into separate files
Date: Sun, 15 Jun 2025 18:50:57 +0000
Message-ID: <417010.c2974574753@nixpkgs.nixlore.dev>
In-Reply-To: <417010@nixpkgs.nixlore.dev>
References: <417010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417010#issuecomment-2974574753
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `kdePackages` is already one file per package, there's just a lot of supporting infrastructure.

Ah, ok. My script to investigate maintainer/file relationships returns ~40 maintainers for `pkgs/applications/kde/default.nix`. So any change to this file would, in theory, ping 40 maintainers. That's not happening because of the limit of 15. This happens because `pname`, `src` and `version` are "redefined" in that file.

(that's how KDE made my list. Of course there are *many* more cases like that, not just `kdePackages` - and those are a different problem to solve than the case here.)

> Anyway, it's probably fine to ping the KDE maintainers on any change to `pkgs/kde`.

To clarify: I assume with KDE maintainers you mean the codeowners. Or are you saying it would actually be *good* to ping the 40 maintainers mentioned above?
