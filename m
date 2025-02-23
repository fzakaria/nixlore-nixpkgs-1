From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxd: Since dqlite was updated to 1.18.0 lxd fails with "Error: Failed to start dqlite server: raft_start(): io: LZ4 not available"
Date: Sun, 23 Feb 2025 10:46:18 +0000
Message-ID: <383962.c2676766743@nixpkgs.nixlore.dev>
In-Reply-To: <383962@nixpkgs.nixlore.dev>
References: <383962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383962#issuecomment-2676766743
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've faced this error and solved it by following the piece of advice from https://discuss.linuxcontainers.org/t/lxd-to-incus-migration-did-not-succeed-and-i-appear-to-have-lost-my-instances/18215/8:

More or less, I navigated to `/var/lib/incus/database/global/` and decompressed manually the lz4-compressed files.
