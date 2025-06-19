From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubelet: unable to initialize unpacker: no unpack platforms defined: invalid argument
Date: Thu, 19 Jun 2025 08:28:55 +0000
Message-ID: <414683.c2987201752@nixpkgs.nixlore.dev>
In-Reply-To: <414683@nixpkgs.nixlore.dev>
References: <414683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414683#issuecomment-2987201752
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add a few [possibly] related issues for future reference:
- `containerd` issue mentioning this exact error message: https://github.com/containerd/containerd/issues/11606
- the PR with the fix, as far as I can tell (merged to master, but not backported to any 2.1.x release yet): https://github.com/containerd/containerd/pull/11927
- PR about the erofs snapshotter breaking because of some change to error handling (may be related, merged in 2.1.2): https://github.com/containerd/containerd/pull/11935

The issues imply that the workaround is to specify an unpack snapshotter as described in the first link above.  I tried that, it didn't work for me, but I didn't have the time to properly look into it, so I don't know if the zfs snapshotter is special or if I just screwed up the configuration such that the workaround didn't work.
