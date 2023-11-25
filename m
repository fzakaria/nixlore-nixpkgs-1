From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] budgie.magpie: Don't install shared components
Date: Sat, 25 Nov 2023 11:33:58 +0000
Message-ID: <269553.c1826287260@nixpkgs.nixlore.dev>
In-Reply-To: <269553@nixpkgs.nixlore.dev>
References: <269553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269553#issuecomment-1826287260
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so the reason is `NIX_GSETTINGS_OVERRIDES_DIR` has greater priority than `XDG_DATA_DIRS` so using `gnome.mutter` as provider in `budgie.budgie-gsettings-overrides` should be fine to avoid the gdm crash.

But by doing 31c1161b085f151234812086269881b0adeb7257 this package no longer provides `org.gnome.mutter`'s gschema and the keybinding files, does it make sense to re-add mutter to [budgie-desktop](https://github.com/BuddiesOfBudgie/budgie-desktop/blob/74b65648250deae4277f83fe0dc38eb876cdf39b/src/daemon/settings.vala#L79) (you will still need magpie for build dependency) and [b-c-c](https://github.com/BuddiesOfBudgie/budgie-control-center/blob/3c179d3710901b1c8c073bb1df68dd6b255c8aec/panels/multitasking/cc-multitasking-panel.c#L85) (this one probably no longer need magpie)?

@ofborg test budgie
@ofborg eval
