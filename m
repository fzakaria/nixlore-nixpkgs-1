From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.25.0 -> 1.26.0
Date: Fri, 21 Jun 2024 00:12:20 +0000
Message-ID: <317826.c2181757777@nixpkgs.nixlore.dev>
In-Reply-To: <317826@nixpkgs.nixlore.dev>
References: <317826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317826#issuecomment-2181757777
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> import sources.libinput { } is a nixpkgs instantiation, yes?

Correct. Yeah, you're right, I messed up with the overlay.
I tried doing
```nix
      (final: prev: {
        libinput = pkgs.libinput.overrideAttrs (o: {
          version = "1.26.0";
          src = pkgs.fetchFromGitLab {
            domain = "gitlab.freedesktop.org";
            owner = "libinput";
            repo = "libinput";
            rev = "1.26.0";
            hash = "sha256-mlxw4OUjaAdgRLFfPKMZDMOWosW9yKAkzDccwuLGCwQ=";
          };
        });
      })
```
to make sure, I just have the updated libinput version with the correct dependencies.
But it results in the same build error, not really sure what's causing it.

https://releases.nixos.org/nixpkgs/nixpkgs-24.11pre640317.38d3352a65ac/nixexprs.tar.xz is the channel I'm using.
> For example both the below this does work for be in x86_64-linux:

I'm also on x86_64-linux

Sorry for holding up the update :/
