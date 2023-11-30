From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: set 29 as default version and remove 28
Date: Thu, 30 Nov 2023 10:19:51 +0000
Message-ID: <270558.c1833474136@nixpkgs.nixlore.dev>
In-Reply-To: <270558@nixpkgs.nixlore.dev>
References: <270558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270558#issuecomment-1833474136
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we should be removing 28 already. Let's do that closer to next release.

Could you provide your reason behind this?

The convention of Nixpkgs is to keep only one version for each package if possible.  We used to treat Emacs like that.  The fact that we have two versions of Emacs in Nixpkgs is a workaround for [many](https://github.com/NixOS/nixpkgs/issues/247627) broken elisp packages when we bump Emacs from 28 to 29.

In this PR, I want to fix broken elisp packages with Emacs 29 and set 29 as the default version.  After doing so,  I see no benefit to keep Emacs 28 around and no harm to remove it.

> This needs a release note either way.

Release notes are not added for the bumps of older versions like 27 and 28.  Also, we already have one release note about Emacs 29 for 23.11.

> The 29 by default bump should have probably already happened. Whoops. cc figsoda RaitoBezarius do you think we can smuggle that into the release still or is it too late?

I do not think it matters.  We can always backport changes to stable releases, right?
