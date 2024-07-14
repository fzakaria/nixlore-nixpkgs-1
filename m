From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] simutrans: 121.0 -> 124.3.1; adopt, refactor
Date: Sun, 14 Jul 2024 13:14:29 +0000
Message-ID: <308395.c2227345449@nixpkgs.nixlore.dev>
In-Reply-To: <308395@nixpkgs.nixlore.dev>
References: <308395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308395#issuecomment-2227345449
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Furthermore, if the wrapper doesn't change any behavior and just fixes running the program, just provide the wrapped version. I think in simutrans' case, we can just remove that weird binaries passthru business.

I would say that it *does* change behaviour in its current state, and thus "should" have an unwrapped variant, but looking more closely at the command line arguments behaviour, i see that we could definitely modify it to work without "modifying behaviour". In particular, what the wrapper does is three things:

- It changes the default "user dir".  This can always be overridden by setting `SIMUTRANS_USERDIR`
- It changes the default "install dir". This can always be overridden by setting `SIMUTRANS_INSTALLDIR`
- It changes the default "base dir". This is normally overridden by passing `-set_basedir`, but since we pass it already, that one takes priority

The change necessary would be to put this as a suffix argument rather than prefix, and then i can see the unwrapped version being wholly unnecessary. (i tested the behaviour of the parser, and it accepts multiple `-set_basedir` args with the first one always taking precedence)

> Well, I guess users will generally expect what upstream does here.

As a user, i do not like what upstream is doing (prefers `~/simutrans`). In particular, i don't expect any programs to write non-dotfiles to my home directory. In testing this package, the game would write to my locally checked out repository anytime i passed the wrong arguments to override it. I do, however, like how upstream handles it within their Flatpak package (writes to `$XDG_DATA_HOME/simutrans`) and as a user i do not expect it to violate the XDG basedirs spec. However, it is not my choice to make just because of how i prefer it be done. Upstream thinks users expect it to be in `~/simutrans` because "that's how it has been for more than twenty years" and that's fair enough, but in nixpkgs we have likely no users that have been using it for twenty years, and even so, the package didn't follow this to begin with.

> it would be nice if we could use `fetchpatch` to get those patches instead of putting them into nixpkgs

~~I agree, but there isn't an obviously good place to fetch these from? The subversion repository has no primary web interface, so we'd have to fetch it from e.g. a git mirror. There are two github mirrors and they do not provide identical patches. Here's a commit from yesterday in [aburch/simutrans](https://github.com/aburch/simutrans/commit/502de2842e4def6e7694a5f1cc8060fb4a5d7aa4.patch) and [simutrans/simutrans](https://github.com/simutrans/simutrans/commit/a004ef2b132224d677cbd439a07e08af72676fd0.patch). That's the main reason i didn't want to fetch from github; it's not the canonical source.~~

~~I suppose one way to do it (lol) is to actually fetch that revision and the one before, and creating a diff. This is the worst way to do it, but would be "from the canonical repo". Obviously we're not doing that. If there is a real way to fetch SVN revisions as patches, i'd be happy to use that! But as far as i can tell, there isn't, so that's why i've been fetching them "manually".~~

In writing this all, before hitting the big green button to publish this reply, i figured i'd take a look at subversion's command line. Apparently a command like `svn diff --git svn://servers.simutrans.org@r11272 svn://servers.simutrans.org@r11273` would probably be good for all we need. So, uh, i'll be seeing if i can implement that soon! `miniupnpc.patch` is staying though, since that one is *actually* modified from the source. A relevant question is if such a helper belongs in this pull request, or if i should add it to nixpkgs in a separate PR? Since i could see this being useful outside of simutrans.
