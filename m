From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions are built questionably
Date: Sat, 16 Dec 2023 16:13:01 +0000
Message-ID: <274579.c1858857779@nixpkgs.nixlore.dev>
In-Reply-To: <274579@nixpkgs.nixlore.dev>
References: <274579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274579#issuecomment-1858857779
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appreciate you taking the time, very informative!

> This specific scenario you describe might indeed fail, however it is not supported in the first place. `gnomeExtensions` is about the Gnome extensions for the currently packaged Gnome version in Nixpkgs. Older Gnome versions are not supported, this is what we have the `gnomeXYExtensions` attributes for as fallback.

This makes perfect sense, and perhaps should be stated explicitly somewhere.

> > I.e. the raw version-specific attsets (gnome43Extensions, etc.) contain many extensions that don't, in fact, actually work.
> 
> Many extensions in `gnomeExtensions` don't work either.

:smile: 

> > Why are those raw attrsets exposed at all?
> 
> Many do work though. They are a reasonable escape hatch when things go wrong (for example some very old extensions which miraculously still keep working), but they are also a good starting point for applying patches. The extensions packaged there already have 95% of the work done, and fixing them if necessary is quite easy in a lot of times. Yes this is a sub-optimal user experience, but also not having them would probably be worse.
> 
> Unfortunately we cannot patch the old extensions, because the maintenance burden would be too high for that. It is preferable to focus our limited development resources towards fixing more extensions to run on current Gnome. Keep in mind, that Gnome 42 is oldoldoldstable and end of life since March, so expect to having to use the fallbacks and escape hatches.

This also makes total sense when explained.  I guess what would help me (as in, save me from having to carry another private change in my private Nixpkgs fork) is if the process used to obtain `gnomeExtensions` from the raw set were refactored out as a function and exposed also, so I'd be able to apply it to any of the older raw extension sets.  Still something to be done at one's own risk, obviously, but at least without having to patch Nixpkgs first.
