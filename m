From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix reproducibility issues
Date: Wed, 02 Apr 2025 09:04:00 +0000
Message-ID: <393724.c2771908854@nixpkgs.nixlore.dev>
In-Reply-To: <393724@nixpkgs.nixlore.dev>
References: <393724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393724#issuecomment-2771908854
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @raboof Careful I had to rebuild on this machine again because it has pretty aggressive GC. Hash mismatch in the output is still reproducible though.
> 
> Buildlog: https://pastebin.com/wZ3vuq7K

Super useful! Looks like the difference is in the "number of significant virtual address bits" (LG_VADDR), which is 48 on most machines but 57 on the your third one. We can pass a value to configure, but it's not super obvious what the 'conservative' value is. It is used in [`include/jemalloc/internal/rtree.h`](https://github.com/jemalloc/jemalloc/blob/dev/include/jemalloc/internal/rtree.h)
