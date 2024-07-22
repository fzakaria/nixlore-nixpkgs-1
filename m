From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] manuskript: fix broken Python dependencies, add me as maintainer
Date: Mon, 22 Jul 2024 21:17:57 +0000
Message-ID: <329075.c2243831004@nixpkgs.nixlore.dev>
In-Reply-To: <329075@nixpkgs.nixlore.dev>
References: <329075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329075#issuecomment-2243831004
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

interesting. I wasn't able to find any pointers at the upstream project, nor any patches. I guess it is the easiest way to use the older `python311Packages`.
Please don't use a specific version on `manuskript` but change it in `top-level/all-packages.nix` like so:
```
  manuskript = libsForQt5.callPackage ../applications/editors/manuskript {
    python3Packages = python311Packages;
  };
```
If you can re-arrange your commit history like so would be awesome:

1. maintainers: add strawbee
2. manuskript: override python version
3. manuskript: add strawbee as maintainer
