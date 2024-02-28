From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thoughts on `isInOldestRelease`
Date: Wed, 28 Feb 2024 23:12:27 +0000
Message-ID: <291939.c1970073507@nixpkgs.nixlore.dev>
In-Reply-To: <291939@nixpkgs.nixlore.dev>
References: <291939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291939#issuecomment-1970073507
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ohh I was missing a crucial part:
https://github.com/NixOS/nixpkgs/blob/273e190ada1734b5cc624c0a02aa3f2691e84d9b/lib/trivial.nix#L175-L177

I thought that `oldestSupportedRelease` was being backported, but it's not. So on stable releases you'll never suddenly get deprecation warnings, instead this only happens on unstable.

So this means that there's a nice step ladder of:
- Release 23.05 doesn't support the new feature
- Release 23.11 supports both the old and new features without a warning
- Release 24.05 supports both the old and new features, but the old one gives a warning

And during release 23.11, third-party projects will get reports of the warning from unstable users, prompting them to switch to the new feature ahead of release 24.05. So this is looking good to me after all :)
