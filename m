From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niri: generate completions when cross compiling (and possible)
Date: Tue, 15 Jul 2025 10:45:02 +0000
Message-ID: <425270.c3073116066@nixpkgs.nixlore.dev>
In-Reply-To: <425270@nixpkgs.nixlore.dev>
References: <425270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425270#issuecomment-3073116066
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What?? Why emulate?? niri would run just fine on the build platform: we can compile it natively, and just build twice.

But aren't shell completions just... shell scripts? Wouldn't it make way more sense to generate shell completions that are a stub and run on the host and call the `niri` binary we just built, and execute `niri completions fish` or whatever, and source that? The completions are cheap and fast to generate on any host.
