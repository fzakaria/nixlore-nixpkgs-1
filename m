From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolvconf: add option "trust-ad" when `useLocalResolver` is enabled
Date: Thu, 04 Apr 2024 21:43:09 +0000
Message-ID: <296584.r1981247453@nixpkgs.nixlore.dev>
In-Reply-To: <296584@nixpkgs.nixlore.dev>
References: <296584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296584#pullrequestreview-1981247453
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

"trust-ad" says that if the recursive DNS resolver says DNSSEC is validated, then trust that it actually does so. This is not the default because doing so would mean that (1) you trust the DNS server and (2) you trust the network path to the DNS resolver (since you can't verify that UDP packets are not tampered with). For local resolver both of them are satisfied.

See also the setting from systemd-resolvd: https://github.com/systemd/systemd/blob/36ca167220eb5d89f69478aeff96f8d0b6ca438b/src/resolve/resolv.conf#L18

Reviewed-by: nbdd0121 <nbdd0121@users.noreply.github.com>
