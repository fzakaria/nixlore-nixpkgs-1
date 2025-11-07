From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Hetzner Cloud image builder
Date: Fri, 07 Nov 2025 14:41:57 +0000
Message-ID: <375551.c3502957690@nixpkgs.nixlore.dev>
In-Reply-To: <375551@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551#issuecomment-3502957690
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the fallback again, because I realized `networking.useDHCP = true` (the NixOS default) is fine for this. The default NixOS DHCP config also works fine if only IPv4 is required on the primary interface, so I made `networking.useNetworkd = true` a lower `lib.mkDefault` priority, allowing opt-out.

We've been using this for a while now without issues. Perhaps this can still make the 25.11 release cycle?

(The CI failures appear to be Cachix service failures)
