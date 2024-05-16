From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS modules should not set environment variables to executable names available in $PATH
Date: Thu, 16 May 2024 13:46:53 +0000
Message-ID: <311207.c2115297674@nixpkgs.nixlore.dev>
In-Reply-To: <311207@nixpkgs.nixlore.dev>
References: <311207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311207#issuecomment-2115297674
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For instance, fcitx should probably not be available in the gloabl `$PATH` and not be changed depending on `$PATH` context as it's more or less a component of the desktop session and should probably not change when entering a nix shell.

for non executable references to the nix store and for executable refrences to the nix store that are not in `/run/current_system/sw/bin` I had idea to make a new directory under system build, in similar way how etc is, to store symlinks to the nix store, which would stay the same even if those references to nix store after `nixos-rebuild test` would be updated.
