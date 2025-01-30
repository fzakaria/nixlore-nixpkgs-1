From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: Files in /etc/fish/functions are not read
Date: Thu, 30 Jan 2025 14:09:59 +0000
Message-ID: <377948.c2624620650@nixpkgs.nixlore.dev>
In-Reply-To: <377948@nixpkgs.nixlore.dev>
References: <377948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377948#issuecomment-2624620650
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a feeling that `/nix/store/baax6xdshr2sx05hfshc0szi86ck3k0z-fish-3.7.1/etc/fish/functions` does not belong there, and ought to be `/etc/fish/functions` instead. `/etc` is meant for user-defined configurations, so including it as part of a Nix store output seems contradictory.

`/nix/store/*-fish-3.7.1/etc/fish/functions` would be the functions which shipped with `fish` itself, so it makes sense to have the directory in the search path (though it's currently empty on nixos-unstable)

To add things to `/run/current-system/sw/etc`, they need to be (in a derivation which is) added to `environment.systemPackages` rather than `environment.etc`; I'll suggest a change in the o.g. PR.

Regarding whether `/etc/fish/functions` should be added to the search path, I'll leave that to the `fish` maintainers.
PS: Note that `/etc/fish/*.fish` seems to be used, so using `/etc/fish/functions` would be consistent.
