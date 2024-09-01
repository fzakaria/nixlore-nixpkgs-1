From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [24.05 backport] nodejs changes
Date: Sun, 01 Sep 2024 13:59:25 +0000
Message-ID: <336570.c2323351970@nixpkgs.nixlore.dev>
In-Reply-To: <336570@nixpkgs.nixlore.dev>
References: <336570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336570#issuecomment-2323351970
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with Maximilian, not backporting that `ninja` change minimizes the risk of breakage. I don't remember exactly if I dropped it because of a build failure, I think I didn't even try to resolve the conflicts and just skipped it. FWIW I'm not against backporting it ever, but I'd rather not be the one doing it.

> Would it be an option to just backport the bumps and bugfixes (if any?)

Unless I'm missing something, that's currently the case. The changes are either version bump, bug fixes, or "ineffective" changes included just to minimize the amount of conflicts (i.e. all test-related changes don't have any impact on the 24.05 branches because we don't run the tests there, see https://github.com/NixOS/nixpkgs/commit/21e378223cbc13bfff4984486265fd8310d063ee).
