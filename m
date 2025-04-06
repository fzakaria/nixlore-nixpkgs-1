From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: remove useXWayland option
Date: Sun, 06 Apr 2025 14:04:46 +0000
Message-ID: <395817.c2781440750@nixpkgs.nixlore.dev>
In-Reply-To: <395817@nixpkgs.nixlore.dev>
References: <395817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2781440750
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So we're going to prioritise XWayland support on non-NixOS distributions which would already require hacks to make the desktop environment usable over making the desktop environment usable to the vast majority of NixOS users since they likely don't have the resources to compile it locally?

This is a false dichotomy.  The NixOS module could use the default cosmic-comp, and if it really needs to have an option to disable Xwayland, override it in that case.  Then rebuilds would be limited to users who opted in by disabling Xwayland.  Another option would be to have a whole wrapper derivation, and then nobody would need to rebuild, but I don't think that would be worth the complexity.
