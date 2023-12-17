From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland-run: init at 0.0.2
Date: Sun, 17 Dec 2023 00:40:02 +0000
Message-ID: <273453.c1858999521@nixpkgs.nixlore.dev>
In-Reply-To: <273453@nixpkgs.nixlore.dev>
References: <273453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273453#issuecomment-1858999521
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work, but putting both weston, cage and mutter in the closure is quite excessive.
In `share/wlheadless/wlheadless.conf` it seems weston is the default compositor, and cage and mutter are simply configurable options. Lets remove those

Up for discussion is, should we set cage as the default compositor?

Instead of propagating the runtime dependencies, please wrap the `bin/` entrypoints instead.
