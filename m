From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patch code-cursor to remove double window header
Date: Sun, 05 Jan 2025 18:41:31 +0000
Message-ID: <348282.c2571715770@nixpkgs.nixlore.dev>
In-Reply-To: <348282@nixpkgs.nixlore.dev>
References: <348282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348282#issuecomment-2571715770
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ultimately, the proper fix needs to come from cursor. I doubt their business model is sustainable if they keep shipping half-baked releases. But let's continue to think about how to package a patch.

> Maybe one could simply add an option to the module that allows the users to enable the patch if desired.

I think the smartest way to do this would be to create a `code-cursor-gtk` derivation that takes its `src` from `code-cursor`, then patches and repackages the AppImage. You can set the platform as linux-only. 

That way, you get updates whenever the parent package updates and we de-risk the generic code-cursor build. In fact, Darwin-{x86,ARM} was just added to the package today so it makes even more sense to have a custom package for the patched version.
