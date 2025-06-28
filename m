From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bindfs: incompatibility with fuse3 results in many different packages crash with SIGBUS
Date: Sat, 28 Jun 2025 03:37:39 +0000
Message-ID: <420513.c3014904554@nixpkgs.nixlore.dev>
In-Reply-To: <420513@nixpkgs.nixlore.dev>
References: <420513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420513#issuecomment-3014904554
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stack traces have been helpful in discovering what kind of memory access was failing in SIGBUS.

My current theory is the underlying filesystem is mishandling a `mmap`'d file somehow, causing an otherwise normal read/write to fail with SIGBUS.

The fact that both users confirmed here were using `bindfs` is also evidence in favor.
