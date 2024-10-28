From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Enable systemd-machine-id-commit.service
Date: Mon, 28 Oct 2024 15:34:00 +0000
Message-ID: <351151.c2441926970@nixpkgs.nixlore.dev>
In-Reply-To: <351151@nixpkgs.nixlore.dev>
References: <351151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351151#issuecomment-2441926970
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the `systemd-machine-id-commit.service` needed at all when doing that?

As I understand it, yes. On first boot, `/state/etc/machine-id` contains `uninitialized\n` and a symlink `/etc/machine-id -> /state/etc/machine-id` is created in stage 1. After switch root the machine-id is populated in the tmpfs mount (~I think coming from the -setup service~ edit: something else is creating the tmpfs) and then the commit service is needed to persist that to the underlying fs.
