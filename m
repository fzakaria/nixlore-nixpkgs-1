From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Sat, 24 Feb 2024 21:18:23 +0000
Message-ID: <288841.c1962733533@nixpkgs.nixlore.dev>
In-Reply-To: <288841@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#issuecomment-1962733533
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On Sun Feb 25, 2024 at 4:22 AM NZDT, Toma wrote: @jtbx do you know how the source file paths could be removed from the binaries? I couldn't really find any solutions online about why they are even put there. Perhaps this has something to do with D build caching?
> It happens because of exception handling, for instance `throw new Exception("hello");` will produce a stack trace with the name of the source file and the exception's error message in it. Unfortunately the source file name is still included in the stack trace even with debug info turned off and maximum optimization. I don't know how to get rid of this at the moment but I'll look into it later.

Thanks for the explanation :) I guess it's not too much of a problem to have those in the binary.

From what I've seen, there are paths that are relative:
`../.dub-deps/something`
and paths that are absolute
`/build/.dub-deps/something`
inside the binaries.

The relative ones are completely fine, but the absolute ones could lead to some non-deterministic behaviour in some really niche situation. I think it's fine to keep it as it is.
