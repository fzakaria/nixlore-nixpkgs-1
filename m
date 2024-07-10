From: "axman6" <axman6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Miso Sample app
Date: Wed, 10 Jul 2024 10:44:52 +0000
Message-ID: <313998.c2220172943@nixpkgs.nixlore.dev>
In-Reply-To: <313998@nixpkgs.nixlore.dev>
References: <313998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313998#issuecomment-2220172943
X-GitHub-Login: axman6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error above comes from the very simple default.nix for the miso repo's sample app:

```nix
with (import (builtins.fetchTarball {
  url = "https://github.com/dmjio/miso/archive/refs/tags/1.8.tar.gz";
}) {});
pkgs.haskell.packages.ghcjs.callCabal2nix "app" ./. {}
```

so it doesn't look like a lot could be going wrong on the miso side (unless it uses some cabal features cabal2nix doesn't support?).
