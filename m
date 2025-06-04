From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: change `cfg.database.createDatabase` default from `true` to `false`
Date: Wed, 04 Jun 2025 16:24:45 +0000
Message-ID: <413498.c2940651291@nixpkgs.nixlore.dev>
In-Reply-To: <413498@nixpkgs.nixlore.dev>
References: <413498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413498#issuecomment-2940651291
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We (`forgejo.meta.maintainers`) had a small discussion about this in the NixOS Forgejo matrix room and came up with
- #413776

If we understand it correctly, you experienced data loss while running patroni because nixos/patroni and nixos/postgresql use the same directory under NixOS by default and nixos/forgejo enabled and started nixos/postgresql while you had nixos/patroni already running.

Instead of trying to fix this in nixos/forgejo and only nixos/forgejo, #413776 ensures that patroni and postgresql never use the same directory at the same time.
This will prevent similar data loss from happening when running patroni across all NixOS modules that configure and enable nixos/postgresql in some way or another.

What do you think?
