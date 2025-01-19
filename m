From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sun, 19 Jan 2025 12:43:02 +0000
Message-ID: <368739.c2600844512@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2600844512
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theoretically, for Nixpkgs/NixOS-side bugs and large omissions in Nixpkgs/NixOS-specific documentation, it's a GitHub issue, for «how to do things» which are complicated or not but probably not a Nixpkgs-side bug, thats Discourse (probably category «Learn»)

I have never looked into BtrFS space allocation. The fact that it is copy-on-write, and even removing a file sometimes need to allocate extra before freeing the space, doesn't help. The allocator behaviour probably depends a lot on the exact write/removal patterns.

Ext4 allocation is more straightforward in that sense, but you need to pre-spend the space on the maximum number of inodes you will ever have.
