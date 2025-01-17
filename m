From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Fri, 17 Jan 2025 22:59:08 +0000
Message-ID: <354836.c2599344338@nixpkgs.nixlore.dev>
In-Reply-To: <354836@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#issuecomment-2599344338
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ah wow I didn't realize ya'll had started this. Please beware ArchiveBox v0.8.x-rc is still very much in flux and none of it is guaranteed to stay the way it is. Thank you for all of the effort you've put in so far here, and I apologize in advance for any extra work created for nix people as a result of my work on v0.8.x breaking things.
> 
> I recommend waiting until v0.9.0 drops before investing tons of hours packing stuff, v0.9.0 will be the first new stable release incorporating the learnings from the v0.8.x pre-releases.
> 
> v0.8.x should really be thought of as a private beta only. Because the project is open source there's no point in making anything actually "private". A few of the beta RCs break migrations, delete data in some edge cases, and have other rough edges, if a user really wants to run it they should be willing to build the project from source.
> 
> Making pre-releases too accessible is a lesson I should know by now, sorry, of course people are excited to use public betas early and want to get them working in their environments. I just have to balance keeping it easy for core ~30 devs who beta test ArchiveBox RCs, and keeping the experience good for the average user who isn't ready to face weird BETA bugs and lose data.

Hey Nick! I'm definitely not planning to release this as an update to the Archivebox package until 0.9.0 drops, the intent in opening this PR now is to get a lot of the grunt work and misc packaging effort(new dependencies, any kinks in the system, etc) out of the way, so that once 0.9.0 releases, the work to do is update the package, test, and do final checks before merging. This definitely is more long-term than previous work for a package I've done, but it's been a good experience, and I'm confident we'll be able to have this all wired up when 0.9.0 drops(barring any breaking changes, of course).

None of this is considered production-ready(which is why the PR is marked as draft still), so I'm definitely not encouraging folks to use it in production yet. I still want to write some tests and finish writing the Nix module, so that the automatic configuration and basic functionality tests are there for sanity checks. We're definitely not planning on merging this until the 0.9 release, because we don't want to break current users repeatedly with new RCs.

Also, I'd just like to thank you for your work on Archivebox, it's been a good experience for me seeing how it's structured and it's been a fun(perhaps unintentional) puzzle to get it working with Nix. I think that Nix maybe breaks some assumptions folks have about how to do packaging stuff and dependency management, so I understand that running this package may not be fully supported by the upstream Archivebox project(and if not, I'll add that to the new module documentation). If you'd like to work anything out over chat, I do have an account on the archivebox zulip, I'm `@dish` over there. Glad to answer any more questions you may have here or on zulip!
