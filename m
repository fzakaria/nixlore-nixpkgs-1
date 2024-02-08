From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Thu, 08 Feb 2024 18:06:02 +0000
Message-ID: <284736.c1934674906@nixpkgs.nixlore.dev>
In-Reply-To: <284736@nixpkgs.nixlore.dev>
References: <284736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284736#issuecomment-1934674906
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are many ways... First if you just want to build it, you can just do:

`NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:nixos/nixpkgs/unstable#mathematica`

or even

`NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:nixos/nixpkgs/master#mathematica`

if that was the case.

Now, if you want to *install* it, you have some options.

First, if your nixos config is a flake, you can add nixpkgs-unstable as an input and install specific packages from it, like mathematica. If not, you can add nixos-unstable as a chnnale. But, because of how mathematica works, it is one of the few packages that I personally install with `nix-env`. I'm not sure how to use flakes with `nix-env`, so what I do is:

```sh
git clone https://github.com/NixOS/nixpkgs
cd nixpkgs
# git switch nixos-unstable if you wish 
nix-env -f . -iA mathematica
```
