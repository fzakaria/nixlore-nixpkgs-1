From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: add server support
Date: Thu, 19 Sep 2024 12:36:51 +0000
Message-ID: <267301.c2360872223@nixpkgs.nixlore.dev>
In-Reply-To: <267301@nixpkgs.nixlore.dev>
References: <267301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267301#issuecomment-2360872223
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> The only remaining todo is to disable server by default and add some user friendly way to override it with `withServer = true `. Currently, it is quite hard to do, because [qgis-unwrapped being called in let binding](https://github.com/NixOS/nixpkgs/blob/54a3f8fe8a5124b3f4cf43a77618bb91186f4d97/pkgs/applications/gis/qgis/default.nix#L10) . Any suggestion ?

Well I'd  just propagate the argument:
```
  qgis-unwrapped = libsForQt5.callPackage ./unwrapped.nix { withServer = withServer;  };
```

Not entirely sure this works, as I'm still new to nixpkgs.

I guess https://github.com/NixOS/nixpkgs/pull/259445 won't be of much help, since we need the wrap for python packages right?
