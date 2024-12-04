From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/buffyboard: init
Date: Wed, 04 Dec 2024 20:05:20 +0000
Message-ID: <358941.c2518453388@nixpkgs.nixlore.dev>
In-Reply-To: <358941@nixpkgs.nixlore.dev>
References: <358941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358941#issuecomment-2518453388
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, we already have an unl0kr package / module, which supports entering LUKS passwords during boot. I think this PR probably needs to replace those with this.

[i tried to bump unl0kr](https://github.com/NixOS/nixpkgs/pull/319126) in the past. there were some hardware-specific issues, the type where debugging requires more resources than i have, ~~nor is the current maintainer able to assist~~ (edit: i see maintainership has been passed to hustlerone so this is probably less of an issue now).

i agree with the direction -- to migrate the unl0kr service over to buffybox. @hustlerone [proposed to do that work after this PR](https://github.com/NixOS/nixpkgs/pull/358941#discussion_r1857854069). i think that's perfectly fine. i would suggest adding a `package` argument to the `unl0kr` service, switching the default over to `buffybox`, and then giving **a few months** for the hardware-specific bugs to be ironed out during which users can fallback to the `unl0kr` 2.0.0 package, before removing that.

whatever the case, i don't want to do the `unl0kr` stuff as part of this PR: trying to coordinate that much in one PR is not realistic IMO.
