From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umami: init at 2.15.1
Date: Fri, 07 Feb 2025 18:23:02 +0000
Message-ID: <372220.c2643683570@nixpkgs.nixlore.dev>
In-Reply-To: <372220@nixpkgs.nixlore.dev>
References: <372220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372220#issuecomment-2643683570
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jlesquembre 
I'm looking into this now. I really prefer your approach than the one in the other PR.
Looking into other examples of Prisma applications in nixpkgs, this is what they seem to do as well, and then they execute the migrations in the module:
- pingvin-share: [package](https://github.com/NixOS/nixpkgs/blob/91f1e05e59ec746cfd390eb5c6296b49ce05f73c/pkgs/servers/pingvin-share/backend.nix) | [module](https://github.com/NixOS/nixpkgs/blob/91f1e05e59ec746cfd390eb5c6296b49ce05f73c/nixos/modules/services/web-apps/pingvin-share.nix#L165-L166)
- documenso: [package](https://github.com/NixOS/nixpkgs/blob/91f1e05e59ec746cfd390eb5c6296b49ce05f73c/pkgs/by-name/do/documenso/package.nix) | (no module)

Unfortunately I couldn't find any other Prisma apps, so I'm guessing it's just those two.

As for the `build-geo` command, that indeed seems a pretty easy fix, simply pin the commit at the time we update and it should be good to go.

If you don't mind, I'm going to do some work on this and submit a PR to your fork :)
