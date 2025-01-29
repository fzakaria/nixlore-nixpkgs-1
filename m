From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.corePlugins: init
Date: Wed, 29 Jan 2025 17:47:10 +0000
Message-ID: <377743.c2622432768@nixpkgs.nixlore.dev>
In-Reply-To: <377743@nixpkgs.nixlore.dev>
References: <377743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377743#issuecomment-2622432768
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a collection of important/popular vim plugins.

IMO important and popular are two distinct categories.

> > Ok perfect. Let's go with a small manual list for now and switch to an automatic implementation when the new updater lands.
> 
> Here are some exports for the `most popular` but, you will notice actual core dependency plugins missing since they don't get starred.

Popular could be automated, I guess, but important should not be.

Makes me wonder if down the road we'd want to break this down further... Ignore the naming, but something like:

- `importantPlugins` - i.e. things you almost certainly want
- `popularPlugins` - based on metrics _such as_ stars, although this could still run into issues, such as old/abandoned/replaced plugins that still have lots of stars[^1]
- `corePlugins` - a combination of the above

[^1]: TBH I'm skeptical that a _fully_ automated approach will ever be appropriate here, but I could see automation combined with a whitelist and blacklist working well.
