From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errors when calling `l3build save <test-file>` or `l3build doc`, "can't locate TeXLive/TLUtils.pm"
Date: Sat, 18 Apr 2026 12:53:48 +0000
Message-ID: <352194.c4273698542@nixpkgs.nixlore.dev>
In-Reply-To: <352194@nixpkgs.nixlore.dev>
References: <352194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352194#issuecomment-4273698542
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am reading this only now, but I have pinpointed the problem to the line
https://github.com/latex3/l3build/blob/981385e24be7980b96ff2b4c02cf8c2790a1b7f1/l3build-aux.lua#L194
l3build resets the value of `TEXMFCNF` (except if running `context`), so of course nothing works. We need to patch `l3build-aux.lua` to use the correct value of `TEXMFCNF`. This is trickier than it might seem.
