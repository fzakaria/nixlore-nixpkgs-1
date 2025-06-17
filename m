From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxd: Since dqlite was updated to 1.18.0 lxd fails with "Error: Failed to start dqlite server: raft_start(): io: LZ4 not available"
Date: Tue, 17 Jun 2025 02:45:26 +0000
Message-ID: <383962.c2978747195@nixpkgs.nixlore.dev>
In-Reply-To: <383962@nixpkgs.nixlore.dev>
References: <383962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383962#issuecomment-2978747195
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@voidzero Thanks for the tip.  I'm still on LXD, and this is what I did:

```console
$ systemctl stop lxd.service lxd.socket
$ cd /var/lib/lxd/database/global/
$ file * | grep LZ4
snapshot-1-19456-123394279:        LZ4 compressed data (v1.4+)
snapshot-1-20480-3820118:          LZ4 compressed data (v1.4+)
$ mv snapshot-1-19456-123394279 snapshot-1-19456-123394279.lz4
$ mv snapshot-1-20480-3820118 snapshot-1-20480-3820118.lz4
$ nix-shell -p lz4 --command 'lz4 -d snapshot-1-19456-123394279.lz4'
$ nix-shell -p lz4 --command 'lz4 -d snapshot-1-20480-3820118.lz4'
$ systemctl start lxd.service # this appears to also start the socket
```
