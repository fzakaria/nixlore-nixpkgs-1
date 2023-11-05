From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel update to 6.6.0 breaks CIFS/SMB mounting for DNS-based share addresses
Date: Sun, 05 Nov 2023 11:56:41 +0000
Message-ID: <265521.c1793715914@nixpkgs.nixlore.dev>
In-Reply-To: <265521@nixpkgs.nixlore.dev>
References: <265521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265521#issuecomment-1793715914
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem is introduced here: https://github.com/torvalds/linux/commit/348a04a8d1138c2569549d6f9a3816e3e7513321, specifically, `dfs_mount_share()` is now calling `dns_resolve_server_name_to_ip()` early and unconditionally. This can be verified on a running system by enabling dns_resolver logging (`$ echo 1 | sudo tee /sys/module/dns_resolver/parameters/debug` + `dmesg`). An additional DNS lookup is attempted in 6.0.0 that previously wasn't. 

On current NixOS this lookup fails, presumably because there's no `request-key` binary (unless explicitly installed) and `/etc/request-key.conf` doesn't exist either, see https://github.com/NixOS/nixpkgs/issues/34638. I'd love to prove that this the case but I'm not sure how ... if you have bpftrace program to demonstrate this failure please share!

This behavior also explains `ENOKEY` since it appears that dns_resolver is basically a hack into the kernels' Key Service. Again, a proof would be awesome to see.

Is this NixOS's problem? We compile `cifs.ko` with `CONFIG_CIFS_DFS_UPCALL=y` (and `CONFIG_CIFS_UPCALL=y`) so I'd say yes.
