From: "benhiemer" <benhiemer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald-gateway: remove assertion making system and user args truly optional
Date: Wed, 14 Aug 2024 20:03:19 +0000
Message-ID: <328645.c2289769561@nixpkgs.nixlore.dev>
In-Reply-To: <328645@nixpkgs.nixlore.dev>
References: <328645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328645#issuecomment-2289769561
X-GitHub-Login: benhiemer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand. Can't you just have both `user` and `system` enabled at the same time? And isn't that the default?

I can enable both at the same time and that is the default, yes. The problem is:

```
${pkgs.systemd}/lib/systemd/systemd-journal-gatewayd --merge --system --user
```

is not the same as

```
${pkgs.systemd}/lib/systemd/systemd-journal-gatewayd --merge
````

Having them both enabled is not the same as having them both disabled (at least if the merge parameter is used in addition). And the nix module does not support disabling them both, which I would like to change with this PR.
