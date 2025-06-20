From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: copilot-language-server: copilot-language-server fails to lauch
Date: Fri, 20 Jun 2025 00:40:20 +0000
Message-ID: <391730.c2989490849@nixpkgs.nixlore.dev>
In-Reply-To: <391730@nixpkgs.nixlore.dev>
References: <391730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391730#issuecomment-2989490849
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Went down a rabbit hole to understand why this happens. Turns out that the LS is a bundled Node app with hardcoded offsets to other parts of the binary to know where to find a payload and unpack the actual useful code. By the time `patchelf` has fixed the loader, rpath and so on, the hardcoded offsets are invalid, and that causes the binary to unpack junk at runtime.

Thanks for looking into it! I have tried to package a few node/js built releases, and patching always breaks things, like here: https://github.com/NixOS/nixpkgs/pull/413207#issuecomment-2930824053

Maybe GitHub will release an open source version of the project which can be built from source... Until then, this is the best we got so far...

And regarding the darwin error above: darwin doesn't support FHS, so we need to find a better solution.
