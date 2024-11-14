From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 12:27:22 +0000
Message-ID: <355785.rc1842136240@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1841997371@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1841997371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842136240
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/porn-vault/porn-vault.sh b/pkgs/by-name/po/porn-vault/porn-vault.sh
> @@ -0,0 +1,7 @@
> +#!/bin/sh
> +cd $(mktemp -d)

If PV requires it, then I think the current approach makes way more sense than trying to link something under `$out` to `/tmp/...` in the derivation itself. So my only doubt is whether this "link farm" should be a `mktemp`-d directory, or something like the unit's `StateDirectory`.

I'll defer to someone more experienced on this question. As mentioned, for example Home Assistant uses `/var/lib/hass` to similarly link stuff like configuration YAML-s, although the application itself is not linked in that case methinks.

A persistent directory does require some more careful handling to not leave stale files behind (basically, `rm` old stuff), but again, this has some precedent in the form of Home Assistant and similar modules. With a persistent dir, this could also probably be moved into a `preStart` in the unit.
