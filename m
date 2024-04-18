From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkjson: init at 0.4.0
Date: Thu, 18 Apr 2024 22:09:35 +0000
Message-ID: <305068.c2065411987@nixpkgs.nixlore.dev>
In-Reply-To: <305068@nixpkgs.nixlore.dev>
References: <305068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305068#issuecomment-2065411987
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > doesn't exist for Haskell packages at the moment
> 
> Does `mkjson` have to be in `haskellPackages`, though? Seems like we could just have a top level binding for it.

Fun point. I kinda thought that’s how we do it. e.g. nix-output-monitor is packaged this way and I guess that doesn’t actually make sense.

@athas It would actually be quite easy to change. Remove the change in non-hackage-packages.nix. And add a

`mkjson = haskell.lib.justStaticExecutables (haskellPackages.callPackage ... {});`

line to `all-packages.nix`.

Edit: I kinda hope that there is then a way to translate that to pkgs/by-name, it’s probably also easy, but I have never done that.
