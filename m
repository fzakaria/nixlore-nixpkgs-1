From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpn-slice: fix script startup with python > 3.11 on darwin, modernize a little
Date: Sun, 09 Mar 2025 15:59:57 +0000
Message-ID: <385356.c2708931180@nixpkgs.nixlore.dev>
In-Reply-To: <385356@nixpkgs.nixlore.dev>
References: <385356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385356#issuecomment-2708931180
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 [I guess this check for darwin is the culprit](https://github.com/dlenski/vpn-slice/blob/d1f419ad20b5e2590222a93dfa6530e6d91701a6/vpn_slice/__main__.py#L44), then later [this eats the exception backtrace](https://github.com/dlenski/vpn-slice/blob/d1f419ad20b5e2590222a93dfa6530e6d91701a6/vpn_slice/__main__.py#L587). I'll open a bug report upstream.
