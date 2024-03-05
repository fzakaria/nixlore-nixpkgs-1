From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatic `finalAttrs` pattern migration
Date: Tue, 05 Mar 2024 17:36:07 +0000
Message-ID: <293452.c1979295411@nixpkgs.nixlore.dev>
In-Reply-To: <293452@nixpkgs.nixlore.dev>
References: <293452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-1979295411
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the idea was that each fetcher sets `version`. 
It could be something like
- A short rev if `rev` is a git sha
- `stripPrefix "v" rev` if it's `v[0-9].*`
- The rev itself if it's `[0-9].*`
- No `version` attribute otherwise

I don't think fetchers currently set a `version` attribute, so this should be fine.

> This forces users to _not_ use their intuition to override `version`;

At least the package won't have any code that could make them believe that overriding just `version` could work.
I don't think this is an intuition, but rather an idea that occurs because they read the code wrong.
