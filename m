From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron-bin is chronically outdated
Date: Wed, 09 Apr 2025 20:22:24 +0000
Message-ID: <295770.c2790916892@nixpkgs.nixlore.dev>
In-Reply-To: <295770@nixpkgs.nixlore.dev>
References: <295770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295770#issuecomment-2790916892
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Similarly, consumers in nixpkgs that use the unversioned and ever-moving `electron` top-level attribute are making major bumps painful in my experience. [#376770 (review)](https://github.com/NixOS/nixpkgs/pull/376770#pullrequestreview-2585160628) found two obvious "loud" breakages, but a bunch of silent regressions became more obvious in the time that followed after the merge.

Could you link an example of a silent regression that happened? I would like to learn the usual causes.

> Note that some of those regressions that went unnoticed were not due to the major version bump, but rather the fact that we decided to make `electron_35` (and by proxy `electron`) bin-only instead of source+bin back then. However, this does imply that switching from source builds to bin for EOL versions must have caused similar issues in the past. Those just went unnoticed as well.

BTW, for those wondering, this type of error should no longer happen since https://github.com/NixOS/nixpkgs/pull/386808 was merged.

---

I'll try getting rid of the electron_33 (and electron_32) usages.
