From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.kernel.sysctl` not working in LXC containers
Date: Wed, 28 Feb 2024 16:45:17 +0000
Message-ID: <289174.c1969402017@nixpkgs.nixlore.dev>
In-Reply-To: <289174@nixpkgs.nixlore.dev>
References: <289174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289174#issuecomment-1969402017
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @LostAttractor can you test this change? #290570

It works fine for me.
But I don’t know if there are any problems caused by other hard-coded paths in distrobuilder.

And I don’t know whether using sysctl on an unprivileged container will cause the service to fail to start, and whether the startup failure will cause problems.
But it seems that `systemd-sysctl.service` sets `ConditionPathIsReadWrite`, so there should be no problem?
