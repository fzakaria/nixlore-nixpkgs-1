From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/update-users-groups: fix uid/gid instability
Date: Tue, 13 Feb 2024 11:12:03 +0000
Message-ID: <273758.c1941241807@nixpkgs.nixlore.dev>
In-Reply-To: <273758@nixpkgs.nixlore.dev>
References: <273758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273758#issuecomment-1941241807
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change we would lose track of previously used IDs though, won't we? If so we could be reassigning those previously used IDs to new users, which has implications for access management and when reviving users.

I also don't see the exact problem, why is this causing instability?

Could you explain a bit more what the issue is here and why your change will not cause issues with reassigning previously used IDs to new users?

PS: I am running myself a system with root on tmpfs (which is where you said on discourse this issue occurs) but I haven't encountered issues with user or group IDs. I assign explicit IDs to all users and groups I create though, which is also recommended to avoid issues with multiple systems or when reinstalling and restoring data from backups.
