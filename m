From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Revert #16903 zfs: Force sync on shutdown
Date: Thu, 19 Sep 2024 14:27:57 +0000
Message-ID: <343014.c2361154505@nixpkgs.nixlore.dev>
In-Reply-To: <343014@nixpkgs.nixlore.dev>
References: <343014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343014#issuecomment-2361154505
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be a data-loss regression for anyone relying on the current behaviour, so I'm heavily against that. The idea is to allow performance improvements at the cost of time reversal if the system crashes; not to allow it at the cost of data loss on every single reboot.

I'm not sure if `zpool sync` will do the job, but that's testable. If it does not, how about making the forced sync only happen if sync happens to be disabled on some filesystem?
