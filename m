From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 254.6 -> 255.2
Date: Thu, 07 Dec 2023 19:39:57 +0000
Message-ID: <265951.c1845989984@nixpkgs.nixlore.dev>
In-Reply-To: <265951@nixpkgs.nixlore.dev>
References: <265951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265951#issuecomment-1845989984
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be super-nice to get a packaged ukify somewhere in nixpkgs at this point (`systemd-ukify` with python in its closure, a dedicated `ukify` package, etc.).

You can use it now actually via `systemd.override { withUkify = true; }` but it is disabled by default

I wonder if we could start building it for the non-minimal systemd build by default though and just put it in its own `ukify` output (e.g. accessible as `systemd.ukify`) so that way it doesn't end up in the runtime closure unless something uses it?
