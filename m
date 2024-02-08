From: "phijor" <phijor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python311Packages.mdformat-*: propagate dependencies
Date: Thu, 08 Feb 2024 13:15:59 +0000
Message-ID: <287103.c1934105382@nixpkgs.nixlore.dev>
In-Reply-To: <287103@nixpkgs.nixlore.dev>
References: <287103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287103#issuecomment-1934105382
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that this works. I adjusted the MWE shell to call `pkgs.mdformat.withPlugins` directly, and now the plugin works fine (no more wrapping in `python.withPackages` necessary):

```nix
let
  pkgs = import (fetchTarball "https://github.com/nixos/nixpkgs/archive/97cbadde8a3b7c81f00f0c1d1715045051690ed9.tar.gz") {};
in
  pkgs.mkShell {
    packages = [
      (pkgs.mdformat.withPlugins (p: [p.mdformat-footnote]))
    ];
  }
```
