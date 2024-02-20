From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: workDir doesn't work
Date: Tue, 20 Feb 2024 16:18:13 +0000
Message-ID: <289422.c1954568622@nixpkgs.nixlore.dev>
In-Reply-To: <289422@nixpkgs.nixlore.dev>
References: <289422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289422#issuecomment-1954568622
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, that sort of makes sense. You leverage the machinery that pre-creates the state dir, it must be sequenced differently wrt to binds, and then your work dir just lands inside of it. This gives me some ideas, thank you @veehaitch.

(My gut first impression is that the module should maybe do something like that for you if you have workdir set? (handwaving). Because I think if you change `workDir` to not be inside `stateDirectory`, you'll find yourself hitting similar errors as me.
