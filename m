From: "code-asher" <code-asher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 4.19.1 -> 4.22.1
Date: Mon, 18 Mar 2024 23:15:30 +0000
Message-ID: <296105.c2005273691@nixpkgs.nixlore.dev>
In-Reply-To: <296105@nixpkgs.nixlore.dev>
References: <296105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296105#issuecomment-2005273691
X-GitHub-Login: code-asher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On top of the installation issues, it seems we were not building the binary dependencies in VS Code, either, so things like the terminal were not working.  That is mostly fixed now except that the `@parcel/watcher` dependency is still not being built (but I am not getting any build errors for some reason).  Still, I guess this is better than the status quo which is 4.19.1 not building at all.

https://github.com/code-asher/nixpkgs/commit/bea1297255f1c1a34295963b57825683a9176dee

Let me know if you would rather pull that commit into this PR or if I should make a new PR!  Thank you.

I will have to look into the watcher issue later...

**Edit**: not sure if my fix is even right, maybe we are supposed to install dependencies in `installPhase` rather than keeping them around from `buildPhase`, but it does seem like installing twice is a waste of time?
