From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxManualConfig: Use a pure-Nix readConfig
Date: Tue, 09 Apr 2024 16:05:15 +0000
Message-ID: <302802.c2045564211@nixpkgs.nixlore.dev>
In-Reply-To: <302802@nixpkgs.nixlore.dev>
References: <302802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302802#issuecomment-2045564211
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've shipped an implementation [here](https://github.com/tpwrules/nixos-apple-silicon/blob/d47afc3f0f8b3078c818da8609c41340af61a2ec/apple-silicon-support/packages/linux-asahi/default.nix) for about a year and not had any problems, but never quite got around to submitting it upstream.

I think there is some additional subtlety around combining with kernel patch options and string options.

I think IFD is indeed still needed to use `builtins.readFile` on a derivation output instead of just a path. Is there a good reason to have that? Should we just let that happen?
