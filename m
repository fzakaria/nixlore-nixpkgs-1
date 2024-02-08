From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: guix: ~/.guix-home/profile/etc/profile not sourced
Date: Thu, 08 Feb 2024 10:19:21 +0000
Message-ID: <286990.c1933763652@nixpkgs.nixlore.dev>
In-Reply-To: <286990@nixpkgs.nixlore.dev>
References: <286990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286990#issuecomment-1933763652
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I don't know who is responsible of sourcing this file. Perhaps it could be useful to have it in environment.extraInit or somewhere else.

This is primarily intended for the user to source it themselves. You can take a look at [Guix Profiles in Practice chapter](https://guix.gnu.org/cookbook/en/html_node/Guix-Profiles-in-Practice.html) to see more details about it. Besides, the NixOS module already "include" those profiles for you in the following lines so you don't need to source the `$PROFILE/etc/profile` yourself (which only contains envvars like `PATH`, `XDG_DATA_DIRS`, and the like most of the time).

https://github.com/NixOS/nixpkgs/blob/6c75e02c8247363c92beaa7be5af4a741e59bc49/nixos/modules/services/misc/guix/default.nix#L300-L304

Anyways, I'm closing this issue as I don't think this is a bug at all.
