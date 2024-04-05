From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vmTools: misc debian tool improvements
Date: Fri, 05 Apr 2024 18:06:14 +0000
Message-ID: <264147.r1983807515@nixpkgs.nixlore.dev>
In-Reply-To: <264147@nixpkgs.nixlore.dev>
References: <264147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264147#pullrequestreview-1983807515
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran this and found it all worked.

```
$ nix-build --expr 'let pkgs = import ./. { }; in pkgs.callPackage ({ vmTools, ... }:
let distro = vmTools.debDistros.ubuntu2004x86_64; in
vmTools.makeImageFromDebDist {
  inherit (distro) name fullName urlPrefix packagesLists;
  packages = distro.packages ++ ["systemd" "zsh" "vim"];
}) { }'
```

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
