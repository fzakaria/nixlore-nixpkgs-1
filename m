From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pollymc-unwrapped: init at 8.0
Date: Wed, 10 Jul 2024 08:56:25 +0000
Message-ID: <325889.c2219943313@nixpkgs.nixlore.dev>
In-Reply-To: <325889@nixpkgs.nixlore.dev>
References: <325889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325889#issuecomment-2219943313
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> let's ignore DRM part and focus on this

I don't think we should really ignore it considering it's implications...but sure, for the sake of this reply

> pollymc works? yep.

Some things work. Many things also don't. From it's last release based on Prism, polly has not received fixes/updates required for

- Not showing Microsoft refresh tokens in the log
- Working "Sort by" filters in the Modrinth dialog
- Support for Neoforge modpacks from Curseforge
- Resolving issues with settings resetting after saving
- Support for mod info from Neoforge versions >= 20.5
- Preventing multiple crashes
- Fixing many encoding issues
- Importing vanilla Technic modpacks
- Uploading screenshots to imgur

This is just a handful of changes from the last few *minor* releases (keep in mind a major release of Prism is also soon) of Prism upstream and doesn't include any bugs that may be unique to polly. These issues will also continue compounding long into the future with how rapid the pace of the modding community is

pollymc in this PR specifically also isn't in a great state, as only having an unwrapped variant basically restricts this to more advanced users who know how to override Prism's wrapper

> user can play minecraft? yep.

*without owning the game

> in case fn2006 does not show in 4 mounths - someone, if not me, will fork it.

As I said in my previous response, this has already happened. Once again:

> As an alternative I would recommend waiting on (or making) the follow up PR to #313011, where Fjord - the aforementioned fork of this project - was packaged. It no longer has many (any?) of the legal issues mentioned here as it re-added DRM, but still keeps the more legal features of pollymc such as support for FTB modpacks and alternative auth servers

> isn't delete package easier than add?

Considering it could break end user configurations, I wouldn't say it's *much* easier at the very least; I don't see how this matters though. Requesting to add a package you already plan on possibly removing just a few months later (which may or may not be before the branch off into 24.11) isn't a very good practice, and imo the discussion of it is another good sign this shouldn't be merged
