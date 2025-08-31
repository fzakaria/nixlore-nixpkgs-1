From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` hangs when building/switching system
Date: Sun, 31 Aug 2025 11:38:46 +0000
Message-ID: <319440.c3240075074@nixpkgs.nixlore.dev>
In-Reply-To: <319440@nixpkgs.nixlore.dev>
References: <319440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319440#issuecomment-3240075074
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to `nixos-rebuild boot` but this also failed. I discovered that `sudo systemctl daemon-reload` allowed me to successfuly `nixos-rebuild boot`, and it allows me to retry a `switch`, but the switch is hanging at `restarting sysinit-reactivation.target`.

Not clear why it has hung, nothing in the journal, `systemctl list-jobs` is empty, and `systemctl status` appears OK.
