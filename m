From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iproute2: use rt_tables.d to avoid IFD
Date: Fri, 27 Oct 2023 10:54:59 +0000
Message-ID: <263762.r1701511107@nixpkgs.nixlore.dev>
In-Reply-To: <263762@nixpkgs.nixlore.dev>
References: <263762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263762#pullrequestreview-1701511107
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Intuitively I'd say that this breaks old configurations that rely on `environment.etc."iproute2/rt_protos".text = "something"` for appending (as it was pointed out https://github.com/NixOS/nixpkgs/pull/242453#issuecomment-1774139790, thanks @NickCao) lines?

These configurations are possibly assuming that this module would take care of having the default table names in there, which would be no longer the case.

Maybe we could add a warning if `etc/iptables2/rt_tables` is set and propose using to `rt_tables.d/custom` or something around those lines instead?

Oh, and the description needs to be tweaked.
