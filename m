From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fuzzy-logic-toolkit
Date: Sat, 27 Jul 2024 23:20:22 +0000
Message-ID: <330517.c2254279917@nixpkgs.nixlore.dev>
In-Reply-To: <330517@nixpkgs.nixlore.dev>
References: <330517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330517#issuecomment-2254279917
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This build failure only occurs when building using withPackages, building octavePackages.fuzzy-logic-toolkit works fine.

That is expected, because building `octavePackages.fuzzy-logic-toolkit` only compiles fuzzy-logic-toolkit (if it needs compilation) and places those files in the correct directories. However, `withPackages` is the part that actually finds and merges all `octavePackages` you specify, making them available to you.

I suspect that this is technically not `fuzzy-logic-toolkit` at all, but Octave itself.
```
>>>     retval = x .+ y .- x .* y;
                    ^
```
According to [Octave 9's changelog](https://octave.org/NEWS-9.html#deprecated-functions-properties-and-operators), the `.+` operator was completely removed.

fuzzy-logic-toolkit moved from SourceForge to GitHub, and released updated versions, fixing this problem in the process. Because I did not know about the move, the auto-updating script did not catch this update.
