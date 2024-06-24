From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.buildPythonPackage: Separate runtime & build time dependencies
Date: Mon, 24 Jun 2024 20:12:16 +0000
Message-ID: <271597.c2187323725@nixpkgs.nixlore.dev>
In-Reply-To: <271597@nixpkgs.nixlore.dev>
References: <271597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271597#issuecomment-2187323725
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on the Nix side, i feel like we've spent a good deal of effort pushing language-specific logic away from `mkDerivation` wrappers and toward things like setup hooks. in other threads, i'm now being asked to change my packages from:
```nix
nativeBuildInputs = [ poetry-core ];
```
to
```nix
build-system = [ poetry-core ];
```

isn't this a regression? as far as i can tell, `build-system` is some bespoke extra concept every future nixpkgs packager will have to learn once they encounter Python. either we should rework the packaging for every other language and use `build-system = [ cmake ];`, `build-system = [ meson ];`, to regain the uniformity we had before this change, or the benefit from this is really so great as to outweigh the increased load it puts on first-time packagers.
