From: "alex-robbins" <alex-robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-viewer: Audio doesn't work
Date: Tue, 10 Dec 2024 06:48:17 +0000
Message-ID: <356839.c2530585287@nixpkgs.nixlore.dev>
In-Reply-To: <356839@nixpkgs.nixlore.dev>
References: <356839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356839#issuecomment-2530585287
X-GitHub-Login: alex-robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good questions. I've learned two things since my last comment:

1. The buggy behavior is not predictably reproducible in the exact way that I thought. Unlike I said in my last comment, audio doesn't *always* start working again the second time I use virt-viewer after a reboot. As far as I can tell, there's no pattern to whether or when a buggy nixpkgs commit will suddenly start or stop working. The good news is that the bug seems very easy to trigger; if the commit is buggy, but you're not currently seeing the bug, it doesn't take long for it to pop up (in my experience so far).
2. The buggy behavior *is* observable with a freshly created user whose home directory starts out empty.

I've started a bisect. It might take a bit. I'm being extra careful not to get any false negatives in light of the fact that even buggy commits sometimes work for short stretches at a time.

Thanks for your patience.
