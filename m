From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: let systemd setup /etc/machine-id
Date: Fri, 11 Oct 2024 09:31:21 +0000
Message-ID: <327552.c2407018591@nixpkgs.nixlore.dev>
In-Reply-To: <327552@nixpkgs.nixlore.dev>
References: <327552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327552#issuecomment-2407018591
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the solution here is to add an empty `/etc/machine-id` to the EROFS

Probably okay for fixing the test, but systemd would generate a new machine-id on every boot, no?

Also, the `ConditionFirstBoot` mechanism wouldn't work since an empty `machine-id` is currently not considered a first boot condition by systemd.

If the ConditionFirstBoot mechanism should work with an r/o /etc overlay, there must be an exception for `/etc/machine-id`. `machine-id` should be r/w and contain `uninitialized` at the first boot.
