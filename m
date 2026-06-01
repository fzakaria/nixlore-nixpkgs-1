From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/avahi-daemon: make mdns optional and off by default in nssDatabases.hosts to avoid slow dns resolution
Date: Mon, 01 Jun 2026 18:20:27 +0000
Message-ID: <291108.c4595318194@nixpkgs.nixlore.dev>
In-Reply-To: <291108@nixpkgs.nixlore.dev>
References: <291108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291108#issuecomment-4595318194
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with `ping` is that it attempts to perform a reverse lookup (IP -> name) with `mdns`.

1. Ping resolves the hostname (fast).
2. Ping attempts to resolve the IP address back into a hostname.
3. The upstream DNS server fails much of the time as many IP addresses don't have reverse lookup records.
4. NSS falls back on querying Avahi, which times out after 5 seconds.

The _minimal_ MDNS module only performs reverse hostname lookups for `169.254.0.0/16`, so it's a no-op most of the time.
