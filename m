From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygame: mark as broken on darwin
Date: Mon, 21 Apr 2025 00:55:12 +0000
Message-ID: <399467.c2817431522@nixpkgs.nixlore.dev>
In-Reply-To: <399467@nixpkgs.nixlore.dev>
References: <399467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399467#issuecomment-2817431522
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I'm getting the `font_test` crash even in pygame 2.5.2, which was previously working. So now it kinda looks like one of the dependencies must have changed something.

To reproduce:
```console
$ git clone https://github.com/NixOS/nixpkgs
[...]
$ cd nixpkgs
$ git checkout 623c61704e5f642d85f94757ee1f63343768c34c pkgs/development/python-modules/pygame
Updated 2 paths from 2becbb829bc6
$ sed -E -i.bak '
quote> /"/! s/SDL2($|[^_])/_classic\1/g
quote> s/AppKit/apple-sdk/g
quote> ' pkgs/development/python-modules/pygame/default.nix
$ nix-build -A python3Packages.pygame
[many lines of output, followed by a segfault in pygame.tests.font_test]
```

I tried `nix-build --check`ing the working 2.5.2 derivation from 623c61704e5f642d85f94757ee1f63343768c34c, in case something had changed in macOS that was causing the build to fail, but that one still works fine.

Continuing to investigate…
