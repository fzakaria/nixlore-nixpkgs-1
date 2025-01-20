From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Mon, 20 Jan 2025 10:03:37 +0000
Message-ID: <368739.c2601958129@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2601958129
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think Nix GC separately needs to add some symlinks before deleting anything. Ext4 inode allocation is definitely more predictable than BtrFS behaviour, and probably ends up needing less margin overall, but has inode-count limit. Which is probably not a problem until you start debugging TeXLive aggregation or do something like that (with creation of huge numbers of symlinks, repeatedly)
