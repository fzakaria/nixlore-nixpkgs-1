From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add a name option to all systemd units
Date: Sun, 16 Jun 2024 12:57:39 +0000
Message-ID: <297726.c2171578578@nixpkgs.nixlore.dev>
In-Reply-To: <297726@nixpkgs.nixlore.dev>
References: <297726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297726#issuecomment-2171578578
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 yeah, I think it does something very similar indeed. One limitation to your use case might be that you will not get an error for units that are defined but have `enable = false`. But I'm also not sure that that is desirable, because often units express all their dependencies in a generic way, and systemd just ignores them if they don't exist. Many upstream units would not pass this check either, which makes sense because there is no explicit syntax in systemd for optional dependencies. And throwing an error for such cases in NixOS might lead to a lot of additional conditional logic when defining systemd units from nix.

So we do catch typos when using the syntax introduced by this PR, but we don't catch dependencies on disabled units (and I'd argue that we don't want to). 

The other limitation, which it shares with your alternative implementation, is that upstream units (that are coming from systemd itself or from derivations added through `systemd.packages`), are not known by nix at eval time, and so nix will report that the attribute couldn't be found when this syntax is used. I don't think there's a way around that without relying on IFD, which we can't in nixpkgs.
Some units (like `multi-user.target`) have drop-ins defined in nixpkgs, in which case they are known to nix, but many others don't. And if such a drop-in gets removed, you'd need to change your code if you rely on this. 

So yeah, it's not an easy problem, but I do think that this PR allows to catch certain errors that can often occur in large NixOS deployments. 
You can also work around the second limitation by adding no-op drop-ins for upstream units to your own config, just for the sake of making nix aware of those units and to be able to catch typos.
