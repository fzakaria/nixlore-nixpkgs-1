From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Fri, 03 Jan 2025 13:06:08 +0000
Message-ID: <368739.c2569195394@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2569195394
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy-paste probably suffers because `/tmp` is on the same `/` partition.

I suspect your reproduction is highly dependent on which directory metadata goes where on your BtrFS right now to lock up allocations…

But nice that you found something to remove which was removable (it's sometimes complicated with CoW) and also unblocked the situation. 

Can you do GC and `balance` now?
