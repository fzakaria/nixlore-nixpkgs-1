From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Sat, 07 Jun 2025 12:33:34 +0000
Message-ID: <411958.c2952433448@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-2952433448
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, it does: It has "beta" in the version, thus also in the store path. But see below regarding the NixOS module.

I'd argue that this is not enough: not only is it IMHO desirable to have the NixOS configuration reflect stuff like using unstable stuff (I know that that's not always given already), but there's too much tooling out there that is very keen at hiding build-logs (and that includes store-paths) from you by default, e.g. `nix build` without `-L`, `colmena` without `-v` (or the stuff my workplace is using ;) ).

> We could also add this to nixpkgs, but prevent using it in the NixOS module. Would that make a difference for you?

If people are using that, I don't think it's unrealistic that the goal is to actually run it on NixOS. Also, I think we'd get ourselves pretty quickly into a situation where we also lock out people doing `services.postgresql.package = import <nixpkgs/.../postgresql/generic.nix> {}` or whatever custom stuff.

> And even if we don't package the beta version, we could still add the required conditionals to the builder if that comes up.

Agreed.

So yeah, I think I prefer the option to make it easier to consume the builders and let people do whatever they want outside of nixpkgs.
