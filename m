From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: declare all state locations
Date: Fri, 06 Nov 2026 21:16:16 +0000
Message-ID: <273972.c6695807094@nixpkgs.nixlore.dev>
In-Reply-To: <273972@nixpkgs.nixlore.dev>
References: <273972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273972#issuecomment-6695807094
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about we do this the other way around? Configure applications to use certain state directory like `/volumes/postgres` whenever possible

When possible IMO this should be done. But having an option still provides more room for improvement:
- e.g. when moving out the state would be less practical for different considerations
  - e.g. containers, user services, user state, …
  - or when wanting to store this state on different mounts (each user's home on a different LUKS encrypted partition)
- having a list of each state *closure/directory* even when already at that central location provides an easy list about all state with their state holders
  - which could then be linked back to their systemd service to allow e.g. backup software to automatically stop postgres, restore the DB to an older state, then start postgres again, without being actually aware what postgres is

Further, this location already seems to exist in `/var/lib`, at least for most services I run. (With the weird exception of sudo storing its "already lectured" info in `/var/db`.)
