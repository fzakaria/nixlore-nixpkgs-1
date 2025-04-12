From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openssh: 9.9p2 -> 10.0p2
Date: Sat, 12 Apr 2025 22:54:49 +0000
Message-ID: <397626.c2799068317@nixpkgs.nixlore.dev>
In-Reply-To: <397626@nixpkgs.nixlore.dev>
References: <397626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397626#issuecomment-2799068317
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that it would be good to check is that I am not overselling the mlock feature in the relnotes. It locks sshd into memory, certainly, but the ssh auth process and all of its descendants are fork/execs that will not be mlock'ed. So you can certainly run into an issue where your system goes down remotely under memory pressure, but this will at least prevent the sshd master process from breaking this way.
