From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvlc: fixed nonderterministic issue with plugins.dat
Date: Mon, 07 Apr 2025 16:33:18 +0000
Message-ID: <396799.c2783948585@nixpkgs.nixlore.dev>
In-Reply-To: <396799@nixpkgs.nixlore.dev>
References: <396799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396799#issuecomment-2783948585
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think the patch actually works. Mirroring the directory hierarchy somewhere else will not suddenly make the filesystem iteration order (as used in `vlc-cache-gen`) deterministic. In addition the original `vlc-cache-gen` call in `postFixup` will happen after the one you added in `postInstall` and overwrite the cache file again according to the original logic.

It is quite possible that you have in fact observed a deterministic build. The reason is that on many filesystems, the directory order is rather consistent so multiple attempts will lead to the same. I suggest trying on different filesystems or using `disorderfs` with the `--shuffle-dirents=yes` option (it seems that you have to restart the disorderfs between tries, because while the order is randomized, it still appears to be cached) to prevent such false negatives.

Finally now, as you suggested in the other issue, I do think it is better to pursue the upstream approach. I have opened https://github.com/NixOS/nixpkgs/pull/396853 with the patch I intend to upstream vendored.
