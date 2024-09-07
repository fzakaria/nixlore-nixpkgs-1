From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Try to rewrite emacs packages updater.
Date: Sat, 07 Sep 2024 18:43:11 +0000
Message-ID: <330595.c2336402995@nixpkgs.nixlore.dev>
In-Reply-To: <330595@nixpkgs.nixlore.dev>
References: <330595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330595#issuecomment-2336402995
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and `sleep-for` is a code smell to me

In this case, it definitely is. [That passage](https://github.com/NixOS/nixpkgs/commit/1f6a0add1f9cd8e144e5052b483993441b303a0f#diff-8058b6bb84a9c47b4b7073def8dd2bba7d1b3a93e31aeb3f4731cc0b482e6e65R135-R138) is the exact reason, why I implemented [a semaphore package](https://github.com/webnf/semaphore.el): That is [semaphores are made for exactly this use case, where you want to have a maximum number of concurrent resource accesses](https://en.wikipedia.org/wiki/Semaphore_(programming)).

In general, I'd also like to see code sharing with the existing updater, before bringing this in, even though I applaud the effort!
