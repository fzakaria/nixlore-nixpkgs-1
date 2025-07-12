From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localectl list-locales has empty output
Date: Sat, 12 Jul 2025 22:51:08 +0000
Message-ID: <267101.c3066183224@nixpkgs.nixlore.dev>
In-Reply-To: <267101@nixpkgs.nixlore.dev>
References: <267101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267101#issuecomment-3066183224
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feel free to check out my [`systemd-localectl-archive-path`](https://github.com/NixOS/nixpkgs/compare/master...eliasp:nixpkgs:systemd-localectl-archive-path) branch. The tests are currently still failing, hoping to fix this ASAP.

(re: https://github.com/NixOS/nixpkgs/pull/375062#issuecomment-2677156033)

@eliasp Your solution looks promising, but shouldn't we set the `LOCALEARCHIVE_PATH` you defined to something closer to `${pkgs.glibcLocales}/lib/locale/locale-archive`?

Just commenting here because I'm running into this issue myself: I want to have a way to list the *available* languages on NixOS, not just the ones *built into the system closure*. I feel like `localectl list-locales` is the way to do that, but the way it's hardcoded into an FHS path [here](https://github.com/systemd/systemd/blob/v257.6/src/basic/locale-util.c#L103) and [here](https://github.com/systemd/systemd/blob/v257.6/src/basic/locale-util.c#L167) feels like a bit of an oversight to me.

It would also make sense to me if it would be possible to override such a path at runtime with an environment variable (especially since we can then set that inside NixOS' `i18n` module, without breaking non-nixos) or flag. Such a patch might even be able to make it into systemd upstream...
