From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Tue, 08 Oct 2024 07:23:02 +0000
Message-ID: <326623.r2353618555@nixpkgs.nixlore.dev>
In-Reply-To: <326623@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#pullrequestreview-2353618555
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just tried this PR on top of `nixpkgs-unstable`. Seems to work nicely. I did have to switch to `systemd-resolved` (`networking.resolved.enable = true;`) though. Without that I couldn't use the VPN accessible hostnames.

So, the 'requirement' for systemd-resolved does seem like a regression, as I do remember it working at least once for v20 without it.

That said, this does fix https://github.com/NixOS/nixpkgs/issues/235986 and now follows upstream again :+1:.

Optionally an assertion on `networking.resolved.enable = true` might be in order?

Reviewed-by: bobvanderlinden <bobvanderlinden@users.noreply.github.com>
