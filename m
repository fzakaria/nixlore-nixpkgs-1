From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: Disable failing doCheck on aarch64-darwin
Date: Mon, 02 Dec 2024 06:20:58 +0000
Message-ID: <359214.c2510673484@nixpkgs.nixlore.dev>
In-Reply-To: <359214@nixpkgs.nixlore.dev>
References: <359214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359214#issuecomment-2510673484
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I traced it to 57b36ea5c83a1841b174ec6cd5e423439fe9d7a0 from #313773 . @toonn does this maybe ring a bell for you? The context here is that since that commit, a test in this compiler has started failing. It uses something like `execve` and tests that the environment of the child process only has exactly the one variable passed to it, but since that commit it has an extra envvar, `__CF_USER_TEXT_ENCODING=0x15F:0:0` (`0x15f` being 351, the uid of the nix builder process).

It doesn't seem to happen in nixpkgs-unstable, only on 24.05. I can't find much more about this envvar online, and whether or not all software is supposed to just accept that it could get this passed in its env, and ignore it. Is this opt-in? Is the test technically wrong on darwin, or...?

I'm trying to figure out if this will at some point start failing in nixpkgs-unstable as well.
