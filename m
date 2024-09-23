From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go_1_23 is not exported for non-Darwin systems
Date: Mon, 23 Sep 2024 10:06:34 +0000
Message-ID: <343923.c2367764562@nixpkgs.nixlore.dev>
In-Reply-To: <343923@nixpkgs.nixlore.dev>
References: <343923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343923#issuecomment-2367764562
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think taball cache more than an hour, but I could be wrong.  `go_1_23` has been on unstable for a few weeks now, so it must be something else

our of curiosity, on my system

```
nix registry list | grep nixpkgs
system flake:nixpkgs path:/nix/store/yqnfkr9pwy2kja1qnvinzlggc6pi7vyh-source
global flake:nixpkgs github:NixOS/nixpkgs/nixpkgs-unstable
```

maybe on you version of nix, nixpkgs is being evaluated as your nixos nixpkgs

can  you try something like `nix search github:nixos/nixpkgs go_1_23` and likewise install is via `nix profile install github:nixos/nixpkgs#go_1_23`
