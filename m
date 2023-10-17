From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vpn-slice: add iproute2,iptables to propagatedBuildInputs
Date: Tue, 17 Oct 2023 16:39:32 +0000
Message-ID: <261216.c1766787846@nixpkgs.nixlore.dev>
In-Reply-To: <261216@nixpkgs.nixlore.dev>
References: <261216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261216#issuecomment-1766787846
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message is also slightly misleading in this case. `vpn-slice` looks up the executable in $PATH and only if doesn't find it there it uses the hardcoded path under `/sbin` (https://github.com/dlenski/vpn-slice/blob/28ace485075c0acb98650ffa3d599bde4d1563a5/vpn_slice/util.py#L6).

But if you prefer to use `substituteInPlace` for this, I'm not opposed to update the PR.
