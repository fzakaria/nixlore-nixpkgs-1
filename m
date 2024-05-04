From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: update script is failing
Date: Sat, 04 May 2024 13:35:09 +0000
Message-ID: <308061.c2094203488@nixpkgs.nixlore.dev>
In-Reply-To: <308061@nixpkgs.nixlore.dev>
References: <308061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308061#issuecomment-2094203488
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for noticing and reporting it!

I looked into this a little, but I didn't figure out why it broke, here's my notes.

The error we see in the logs is from here:

https://github.com/nix-community/nixpkgs-update/blob/e2050fb126d1353d6c33b626a8aaf2067b7abe4c/src/Nix.hs#L227-L234

That's looking for the version in the attrPath, which it gets from here:

https://github.com/nix-community/nixpkgs-update/blob/e2050fb126d1353d6c33b626a8aaf2067b7abe4c/src/Nix.hs#L138

Which is:
```
$ EDITOR=echo nix edit k3s_1_28 -f
<nixpkgs>/pkgs/applications/networking/cluster/k3s/builder.nix
```
It's that value because nixpkgs pulls that value from `meta.position`, which is from `meta.description`:

https://github.com/NixOS/nixpkgs/blob/3fb8aadfd03c5fd44ca84a38a41def7c4631dfb3/pkgs/stdenv/generic/make-derivation.nix#L519-L520

https://github.com/NixOS/nixpkgs/blob/9a1693d3dd2bfc5cd150d41669059aa2a8a15455/pkgs/applications/networking/cluster/k3s/builder.nix#L83

So all k3s derivations have a meta.position of `builder.nix`, which doesn't have the version.

I'm able to reproduce this error myself, both with old nixpkgs-update versions and the current one, so I don't think a nixpkgs-update change broke this.

I guess next up is to git bisect nixpkgs itself, and see if that leads to enlightenment as to when this broke :smile:

Alternatively, we could work around this by inverting it so the k3s derivations are the "root" (`k3s/1_28/default.nix` has `meta` set for `position`, and also contains the `versions.nix` stuff, and imports `builder`), instead of having `default.nix` import `versions.nix` + `builder.nix` and combine them.

I kinda like the idea of refactoring them to that structure anyway since it makes `nix edit` work correctly, and feels more "normal"
