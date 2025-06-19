From: "someone-stole-my-name" <someone-stole-my-name@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-language-server: copilot-language-server fails to lauch
Date: Thu, 19 Jun 2025 23:28:14 +0000
Message-ID: <391730.c2989381193@nixpkgs.nixlore.dev>
In-Reply-To: <391730@nixpkgs.nixlore.dev>
References: <391730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391730#issuecomment-2989381193
X-GitHub-Login: someone-stole-my-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [@arunoruto](https://github.com/arunoruto) seems to be in a better shape.
> 
> I am not sure about that. It seems like the `autoPatchelfHook` breaks the binary in an unexpected way... I am not familiar with it, and the issue isn't really reproducible on my end (the linking issue).
> 
> Let's wait if some other folks have a similar problem and report their findings.

Went down a rabbit hole to understand why this happens. Turns out that the LS is a bundled Node app with hardcoded offsets to other parts of the binary to know where to find a payload and unpack the actual useful code. By the time `patchelf` has fixed the loader, rpath and so on, the hardcoded offsets are invalid, and that causes the binary to unpack junk at runtime.
