From: "Rua" <Rua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/autoUpgrade: Network unreachable when using remote flake
Date: Thu, 20 Feb 2025 14:03:10 +0000
Message-ID: <383618.c2671596104@nixpkgs.nixlore.dev>
In-Reply-To: <383618@nixpkgs.nixlore.dev>
References: <383618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383618#issuecomment-2671596104
X-GitHub-Login: Rua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some investigating, I suspect that the cause may be that it's using an IPv6 address. When `network-online.target` happens, it's only waiting for *some* network connectivity. So probably IPv4 comes online first, triggers the target, and then the upgrade service fails when it tries IPv6.
