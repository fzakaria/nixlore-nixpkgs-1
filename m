From: "matttbe" <matttbe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mptcpd: init at 0.13
Date: Fri, 15 Nov 2024 12:50:41 +0000
Message-ID: <355928.c2478744440@nixpkgs.nixlore.dev>
In-Reply-To: <355928@nixpkgs.nixlore.dev>
References: <355928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355928#issuecomment-2478744440
X-GitHub-Login: matttbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/teto/mptcp-flake/blob/main/modules/mptcp/default.nix

@mweinelt Please note that this old nix module was designed for an old out-of-tree kernel supporting a different implementation of MPTCP than the one that is now in the upstream kernel. See this line:

> [Default mptcp kernel to use. For now the module works only with the out-of-tree module.](https://github.com/teto/mptcp-flake/blob/main/modules/mptcp/default.nix#L22)

Most (all?) of the option and sysctl names I see there are for the previous out-of-tree, which are not needed. The routing modifications should not be needed as well.
