From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Wed, 04 Dec 2024 23:35:11 +0000
Message-ID: <361573.c2518772555@nixpkgs.nixlore.dev>
In-Reply-To: <361573@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#issuecomment-2518772555
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After rereading this I also tend to think that the wording here is too alarmistic. Essentially you are trying to do three things here

1) tell people about the factual problem, that sometimes the LTS kernel is the only maintained zfs-compatible kernel version, at which point they will need to switch to the LTS kernel to update.
2) scare people away from this setup
3) hammer in the point that they should not ask for support.

I would like this PR to be reduced to 1). That would also make it much less wordy.

Maybe we can put one sentence into the option description. "You have been warned of this problem. nixpkgs will not keep insecure kernels around when this happens." If this is the position that the kernel maintainers have consensus on and are still getting annoyed by these requests in-spite of the warning.

Words like "unsupported" and "will break" seem inappropriate to me, especially at places where they stand without 1). Using stable zfs with a stable kernel, which is officially supported by that zfs version should be supported in nixos. And telling people that their filesystem will break is very scary and while technically true if you mean "breaking eval" it is the wrong wording imo.
