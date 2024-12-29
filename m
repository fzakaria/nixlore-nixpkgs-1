From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python312Packages.pkginfo: 1.11.1 -> 1.12.0
Date: Sun, 29 Dec 2024 18:41:41 +0000
Message-ID: <366944.c2564809686@nixpkgs.nixlore.dev>
In-Reply-To: <366944@nixpkgs.nixlore.dev>
References: <366944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366944#issuecomment-2564809686
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and 1 doesn't seem to be built by hydra?

Hm, on the release-24.11 branch I do this:

```
% nix-build -A python312Packages.jupysql --argstr system x86_64-darwin
these 2 paths will be fetched (0.31 MiB download, 1.59 MiB unpacked):
  /nix/store/y8wnkdggbqsl6pmsdlz5izlydzv1z5jn-python3.12-jupysql-0.10.13
  /nix/store/zn7297sz2g8ray5r48lbbfi1fxhphqqg-python3.12-jupysql-plugin-0.4.5
copying path '/nix/store/zn7297sz2g8ray5r48lbbfi1fxhphqqg-python3.12-jupysql-plugin-0.4.5' from 'https://cache.nixos.org'...
copying path '/nix/store/y8wnkdggbqsl6pmsdlz5izlydzv1z5jn-python3.12-jupysql-0.10.13' from 'https://cache.nixos.org'...
/nix/store/y8wnkdggbqsl6pmsdlz5izlydzv1z5jn-python3.12-jupysql-0.10.13
```

So jupysql seems to build just fine on that branch. However, I can't build it myself either, so it's very likely a sandboxing issue - not a blocker for me.

I'm running a nixpkgs-review with `-j 1` for the 3 platforms I can do now, to confirm the failures on other platforms as well.
