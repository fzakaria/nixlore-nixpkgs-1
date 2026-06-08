From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow authentik packages to be overridden
Date: Mon, 08 Jun 2026 07:04:40 +0000
Message-ID: <334356.c4646219558@nixpkgs.nixlore.dev>
In-Reply-To: <334356@nixpkgs.nixlore.dev>
References: <334356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334356#issuecomment-4646219558
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Edit*: just saw that the *updateScript* PR linked above actually does contain pretty much the same changes, with some flavouring, so I assume that's pretty much the way to go for these kind of packages then.?

A ~~small~~ note here, Ceph had changes merged which use two things (disclaimer: I wrote those things):

- a [package specific scope including subpackages and vendored packages](https://github.com/NixOS/nixpkgs/blob/9b696460ac78b5ccfc17c854d8c976f20456e943/pkgs/by-name/ce/ceph/scope.nix)
- a [unified *src* which is used by those packages](https://github.com/NixOS/nixpkgs/blob/9b696460ac78b5ccfc17c854d8c976f20456e943/pkgs/by-name/ce/ceph/src.nix)

The upside of the *src* is that you can override (or patch, as is the case with Ceph) the *src* once, and have everything else use that.
This also avoids any extra issues when [*sourceRoot* is used as is the case with *authentik*](https://github.com/NixOS/nixpkgs/blob/9b696460ac78b5ccfc17c854d8c976f20456e943/pkgs/by-name/au/authentik/package.nix#L176) (IIRC patches fail to apply in some cases with *sourceRoot*).
Now the interesting part here is that [the main *ceph* package exposes *overrideScope*](https://github.com/NixOS/nixpkgs/blob/9b696460ac78b5ccfc17c854d8c976f20456e943/pkgs/by-name/ce/ceph/ceph.nix#L391) allowing you to introspect into the packages to then override the unified source, or to modify packages individually.

As someone who [needs upstream patches in authentik](https://git.shell.bsocat.net/infra/tree/nixpkgs/patch/authentik-0001-custom-url.patch?id=9ebd70932cf97db8a234c2c13c72e3f308d732e8) in all of the packages, it would be very neat if *authentik* were using something similar.
Also, if anyone knows of a mechanism to do this in a better way, please *please* tell me.

Either way, the *let* binding that the *authentik* package uses at the moment kind of is the worst of all worlds since there is no way to reasonably add patches to any of it (which makes it extra hard to test upstream patches).
