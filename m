From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: only include if `config.console.enable == true`
Date: Fri, 16 Jan 2026 12:31:56 +0000
Message-ID: <363533.c3759827975@nixpkgs.nixlore.dev>
In-Reply-To: <363533@nixpkgs.nixlore.dev>
References: <363533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363533#issuecomment-3759827975
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the config.console.enable = true option is about configuring the virtual console.

The option literally says "Whether to enable virtual console". Wouldn't you expect to disable virtual consoles if you set it to false?

> I don't like this. I feel this should be reverted. We're conflating the the virtual console here and physical consoles.

The changes to console.nix looks correct to me. This module configures the console via systemd-vconsole-setup, so it should pull in that unit and shouldn't touch the gettys.

If anything, it's getty.nix that may need its own `enable` option, instead of being gated by `console.enable`.
