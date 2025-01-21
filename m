From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Tue, 21 Jan 2025 09:15:55 +0000
Message-ID: <368739.c2604120792@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2604120792
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The symlinks do not consume much space, they consume pre-allocated inodes. (Although if you run a lot of attempts to debug something building a symlink tree, you might end up with millions and millions of symlinks, and if you don't run out of inodes first they start adding up even in the sense of the volume)
