From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin
Date: Thu, 20 Mar 2025 23:56:36 +0000
Message-ID: <391407.c2741908646@nixpkgs.nixlore.dev>
In-Reply-To: <391407@nixpkgs.nixlore.dev>
References: <391407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391407#issuecomment-2741908646
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just want to make sure you two aren't talking past each other -- it's not obvious to me whether everyone in this thread is running the same release of darwin emacs. I see at least one reference to emacs30 which implies not macport.

In general, I overall agree that this patch should not have gone in without at least being exposed behind an override, but the emacs experience is full of collecting one-weird-trick hacks like this to make it tolerable. eg: needing a plugin to [make scrolling not suck](https://github.com/jdtsmith/ultra-scroll), needing [magic garbage collector hacks](https://github.com/emacsmirror/gcmh), an aarch64 nixpkgs build that was unusable and crashing [for two years](https://github.com/NixOS/nixpkgs/issues/127902) with a lot of eyes and nobody able to spot what was wrong, list goes on and on. Whether or not this hack actually changes anything for the better or not, it's definitely on-character. So I understand the frustration, but also can't really fault anyone.
