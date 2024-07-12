From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: drop scripted initrd networking
Date: Fri, 12 Jul 2024 08:43:32 +0000
Message-ID: <287043.c2225107635@nixpkgs.nixlore.dev>
In-Reply-To: <287043@nixpkgs.nixlore.dev>
References: <287043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287043#issuecomment-2225107635
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a way to have separate networking configs in stage 1 and stage 2?

This should work:
```nix
boot.initrd.network.enable = false;
boot.initrd.systemd.network.enable = true;
```

See also:
https://github.com/NixOS/nixpkgs/blob/591db34a9b4d569b003aed5936b55b04d3b947ee/nixos/modules/tasks/network-interfaces-systemd.nix#L197
