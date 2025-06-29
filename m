From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: use PATH to search for binaries instead of hard-coding store paths
Date: Sun, 29 Jun 2025 16:50:07 +0000
Message-ID: <350199.rc2173828146@nixpkgs.nixlore.dev>
In-Reply-To: <350199.rc2173824828@nixpkgs.nixlore.dev>
References: <350199@nixpkgs.nixlore.dev> <350199.rc2173824828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350199#discussion_r2173828146
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/env-paths.patch b/pkgs/tools/networking/networkmanager/env-paths.patch

I believe that this is not worth it for things like `dhcpcd` and `nftables` where nobody is going to realistically want to use HM in a situation so size‐constrained that they are getting those out of the closure. Early‐binding those dependencies seems fine to leave in for me. The patch looks like it would be a lot smaller if it targeted only `openconnect`, which appears to be by far the worst offender. `dnsmasq` and `withModemManager` are also likely worth it, but I think we should skip the rest here.

Edit: Apparently NM does not use `dhcpcd` by default, so there may be an argument there.
