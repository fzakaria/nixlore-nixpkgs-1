From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] containers.*.config.nixpkgs: use `host.pkgs.stdenv.hostPlatform`
Date: Sun, 18 Aug 2024 21:47:40 +0000
Message-ID: <335660.r2244411763@nixpkgs.nixlore.dev>
In-Reply-To: <335660@nixpkgs.nixlore.dev>
References: <335660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335660#pullrequestreview-2244411763
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We shouldn't forward `pkgs`, because that would leak the host's `nixpkgs.config` and `nixpkgs.overlays` into the container, which is something that containers are generally expected to prevent, with containers being a means of isolation of various sorts.

I think we should either set `system` in addition to `localSystem`, or accept that `nixpkgs.system` is not for reading and make the error message reflect that.
