From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions are built questionably
Date: Sat, 16 Dec 2023 12:25:15 +0000
Message-ID: <274579.c1858806396@nixpkgs.nixlore.dev>
In-Reply-To: <274579@nixpkgs.nixlore.dev>
References: <274579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274579#issuecomment-1858806396
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why lump extensions over several shell versions into the one attset?

Because most of the time, there is a short lag between the gnome update and the extension update. If we only kept compatible extensions, this would mean to break evaluation for users for a couple of weeks. Another reason for this is that some extensions tend to work on newer Gnome versions without modifications, so they can be used even if they don't explicitly state so.

> Could be a problem, or am I missing something?

This specific scenario you describe might indeed fail, however it is not supported in the first place. `gnomeExtensions` is about the Gnome extensions for the currently packaged Gnome version in Nixpkgs. Older Gnome versions are not supported, this is what we have the `gnomeXYExtensions` attributes for as fallback.

> Why the choice of 3 versions there? If the idea is to support people who are stuck running Gnome shells that are older then the Nixpkgs Gnome shell

No, that is not the intent. The choice of three versions here is a compromise to not break evaluation too much but also not clutter the package set too much. The heuristics behind that number are:

- If an extension has not seen an update for over two Gnome releases (more than a year), then it is reasonable to assume that it won't get any updates anymore and can be dropped.
- Each Gnome update introduces API breakage, sometimes more sometimes less. Some extensions are more affected than others. It is quite common for especially smaller extensions supporting a newer Gnome version without modifications. But with each version bump behind the probability of that gets smaller, and extensions that are three Gnome updates behind are extremely unlikely to still work.

> I.e. the raw version-specific attsets (gnome43Extensions, etc.) contain many extensions that don't, in fact, actually work.

Many extensions in `gnomeExtensions` don't work either.

> Why are those raw attrsets exposed at all?

Many do work though. They are a reasonable escape hatch when things go wrong (for example some very old extensions which miraculously still keep working), but they are also a good starting point for applying patches. The extensions packaged there already have 95% of the work done, and fixing them if necessary is quite easy in a lot of times. Yes this is a sub-optimal user experience, but also not having them would probably be worse.

Unfortunately we cannot patch the old extensions, because the maintenance burden would be too high for that. It is preferable to focus our limited development resources towards fixing more extensions to run on current Gnome. Keep in mind, that Gnome 42 is oldoldoldstable and end of life since March, so expect to having to use the fallbacks and escape hatches.
