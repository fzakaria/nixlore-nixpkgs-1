From: "cscutcher" <cscutcher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxd: Since dqlite was updated to 1.18.0 lxd fails with "Error: Failed to start dqlite server: raft_start(): io: LZ4 not available"
Date: Mon, 24 Feb 2025 11:37:06 +0000
Message-ID: <383962.c2678159616@nixpkgs.nixlore.dev>
In-Reply-To: <383962@nixpkgs.nixlore.dev>
References: <383962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383962#issuecomment-2678159616
X-GitHub-Login: cscutcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've faced this error and solved it by following the piece of advice from [discuss.linuxcontainers.org/t/lxd-to-incus-migration-did-not-succeed-and-i-appear-to-have-lost-my-instances/18215/8](https://discuss.linuxcontainers.org/t/lxd-to-incus-migration-did-not-succeed-and-i-appear-to-have-lost-my-instances/18215/8):
> 
> More or less, I navigated to `/var/lib/incus/database/global/` and decompressed manually the lz4-compressed files.

Thanks, that's a useful tip

edit: Unfortunately that advice doesn't appear to work for me. Looking at my state it doesn't appear to be the databases that are lz4, but various state files in existing machine definitions. 
(I wonder if migrating to incus would solve my problem, since there appears to be a migration script if that discussion is to be believed. Still though, rather not change too many things at once if possible.)
I hadn't heard about the LXD vs incus fiasco, but while I'm inclined to migrate to incus in the future, for the moment I'm still on lxd, which presumably is still intended to support lz4.
