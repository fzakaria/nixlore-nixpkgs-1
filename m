From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Tue, 12 Nov 2024 16:32:11 +0000
Message-ID: <353513.c2471003477@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#issuecomment-2471003477
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this gets too involved, the very least we could do is filtering out the library identifiers entirely and just not making any new guarantees for now. Actually, we could unblock this PR by merely filtering out all auto-identifiers and then adding redirect construction for them later.

That is what i would suggest.

---

I guess once the pages are split out the new automatic library and option docs will follow a certain schema.
The migration for those can be done alongside with splitting them.

Assuming that lib functions and options are stable. This will also yield stable redirects.

---

For breaking changes of the underlying references (lib, options) i would suggest that we introduce another  kind of index for documentation that tracks lib functions that have been deprecated alongside with the reason and some other stuff. (Another PR, feature later)

The deprecation index for options should be possible to build from the options themselves somehow. But i would need to look into that details (option tree) a bit further. (Another PR, feature later)
