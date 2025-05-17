From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: no systemd-journald-audit on containers
Date: Sat, 17 May 2025 14:48:32 +0000
Message-ID: <407996.c2888437155@nixpkgs.nixlore.dev>
In-Reply-To: <407996@nixpkgs.nixlore.dev>
References: <407996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407996#issuecomment-2888437155
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Duplicate of #... with the same comment.

You put the PR number of this PR in here, could you link the correct one?

> I'd prefer we always include all the units.

Hard disagree.
I do not see any benefit of this being present:

```ini
[Unit]

[Socket]




[Install]
WantedBy=systemd-journald.service sockets.target
```

> As the units themselves already have `Condition` to disable them in containers.

As per the above, no.
