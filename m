From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Wed, 31 Jul 2024 20:16:57 +0000
Message-ID: <318614.c2261376501@nixpkgs.nixlore.dev>
In-Reply-To: <318614@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#issuecomment-2261376501
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> More or less related, can we detach those hooks as we do with Waf?

> E.g. we declare `setupHook = ./setup-hook.sh` in cmake. Any and every change in `setup-hook.sh` - even fixing a comment - needlessly rebuilds cmake itself.
> 
> In Waf we have `waf` and `waf.hook`. This way a rebuild of waf is avoided.

I see, thanks for the explanation. Changing this would certainly reduce the number of rebuilds required, yes. It wouldn't help that much with this PR, though, because once I change `pkgs/stdenv/generic/setup.sh`, I'll have to rebuild almost everything anyway, right?

This is probably a good change to have, but I'd consider it out of scope here. I already have a long tail of follow up commits, which I split off earlier, so I don't like to increase scope that much.
