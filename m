From: "voidzero" <voidzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxd: Since dqlite was updated to 1.18.0 lxd fails with "Error: Failed to start dqlite server: raft_start(): io: LZ4 not available"
Date: Fri, 23 May 2025 22:49:05 +0000
Message-ID: <383962.c2905972552@nixpkgs.nixlore.dev>
In-Reply-To: <383962@nixpkgs.nixlore.dev>
References: <383962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383962#issuecomment-2905972552
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this issue. What you need to do is navigate to that directory (`/var/lib/incus/database/global` or in my case `/var/lib/lxd/database/global`), and issue: `file * | grep LZ4`) For each file (i had two) rename the file to `filename.lz4` and then run `lz4 -d filename.lz4`. That fixed / worked around it for me.
