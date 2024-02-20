From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fix krisp module
Date: Tue, 20 Feb 2024 22:11:22 +0000
Message-ID: <290077.r1891626076@nixpkgs.nixlore.dev>
In-Reply-To: <290077@nixpkgs.nixlore.dev>
References: <290077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290077#pullrequestreview-1891626076
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no objections to this getting upstreamed. I did not in fact write krisp-patcher.py, though – that was @Stary2001 – so it's not really my call.

I don't expect the patcher part to need much maintenance; I had to make one change (tweaking a symbol name) in the last year or more.

I _am_ slightly dubious about the approach. I realise that in the normal case, this will run discord by hand for exactly long enough to download krisp, then kill it, apply the patch, and let the normal wrapper script launch it again, but in the case where the patcher doesn't see `installed-module discord_krisp` – maybe one day discord decides to change their logging format – then the `getKrisp` discord instance will presumably run forever. 
Then, until someone notices that krisp is broken and figures out what to do about it, it seems entirely possible that anyone relying on things like the `--enable-speech-dispatcher` flag that the wrapper script adds will be very confused about why their TTS isn't working, even though they definitely enabled `withTTS`.
