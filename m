From: "ipetkov" <ipetkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncoid: incorrectly detects source dataset as non-existent
Date: Sat, 04 Nov 2023 22:54:03 +0000
Message-ID: <264071.c1793573892@nixpkgs.nixlore.dev>
In-Reply-To: <264071@nixpkgs.nixlore.dev>
References: <264071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264071#issuecomment-1793573892
X-GitHub-Login: ipetkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No clue, AFAICT from the logs syncoid cannot find the dataset at all? As in it seems to think that the dataset does not exist at all (and then tries to do a full send instead of an incremental one), but I also see another log entry (`cannot open 'tank/whatever': dataset does not exist`) which does not appear to be logged directly from syncoid

Running the service as root also has the same error which makes me think this is _not_ a zfs permission delegation issue. It's like the service cannot talk to zfs-in-the-kernel properly?
