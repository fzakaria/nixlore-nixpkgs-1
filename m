From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/syncthing: respect the dataDir option"
Date: Sat, 09 Dec 2023 01:55:25 +0000
Message-ID: <272850.c1848083744@nixpkgs.nixlore.dev>
In-Reply-To: <272850@nixpkgs.nixlore.dev>
References: <272850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272850#issuecomment-1848083744
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, after thinking about this more today, the original PR should've added a new option `databaseDir` like suggested in #264029 instead of using `dataDir` in a context where it doesn't make sense. I don't think there's any better solution other than reverting for now.

If we did try to redefine `dataDir` guarded by `stateVersion`, then anyone who was still on an old `stateVersion` would have the old behaviour of `dataDir`. This would require users to update their `stateVersion` if they wanted to configure where db files go, so it would just be better to add a new option anyway. A user shouldn't ever have to update their `stateVersion` to use a new option.

This was a really easy mistake to make with how `dataDir` was named. It would have made things much clearer if it was named `homeDir`.

*but still a bit confusing, because `--home` doesn't actually expect a user home directory:*
https://github.com/syncthing/syncthing/blob/6069cf39e5ab08c084244c84d37503bb5dd0f913/lib/locations/locations.go#L47-L48
