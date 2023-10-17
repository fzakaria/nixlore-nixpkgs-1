From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vpn-slice: add iproute2,iptables to propagatedBuildInputs
Date: Tue, 17 Oct 2023 16:11:17 +0000
Message-ID: <261216.r1682783107@nixpkgs.nixlore.dev>
In-Reply-To: <261216@nixpkgs.nixlore.dev>
References: <261216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261216#pullrequestreview-1682783107
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think this change does what you want? Propagating the inputs doesn't mean they'll be in $PATH at runtime (and even less in `/sbin` as your error messages indicate).

Usually this is solved by patching the source of the derivation. From quick grepping: you can look at `pkgs/servers/monitoring/fusion-inventory/default.nix` for an example of how to do this with `substituteInPlace`.
