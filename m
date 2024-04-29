From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-alloy: init at 1.0.0
Date: Mon, 29 Apr 2024 11:49:55 +0000
Message-ID: <306048.c2082517403@nixpkgs.nixlore.dev>
In-Reply-To: <306048@nixpkgs.nixlore.dev>
References: <306048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306048#issuecomment-2082517403
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, not sure if this is correct, but having fixed some stuff with the package locally, it looks like it requires >8GB of `/tmp` space to build? I use tmpfs for my `/tmp` so it broke for me. Otherwise I was tempted to ask you to add me as a maintainer too because I'll be using this package a _lot_ lol

Yeah, unfortunately nix builds inside /tmp, which is a problem with larger packages. It's a long-known Nix issue, tracked in https://github.com/NixOS/nix/issues/4137#issuecomment-735453964. You can check if it works if you disable tmp on tmpfs, but I fully understand to have reasons for having it like this :-)

> I'm not gonna add myself as a maintainer (especially not with the current controversies). That's why I asked if it's ok to add you as maintainers.
> I'm personally only interested in the convert functionality. But if someone want's to add a module and vm tests I'm very open to that.

Both fair points, thanks for the clarification. As I stated, I'd be up to maintaining it, but only if/once I use it, so I'll see if I get to migrating some of my configs to it, and cough up a NixOS module (and test) for it. I'll keep this PR updated (and probably push them to it if that's ok)
