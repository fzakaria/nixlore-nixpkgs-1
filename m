From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crosvm: 119.0 -> unstable-2024-01-02
Date: Tue, 02 Jan 2024 22:17:53 +0000
Message-ID: <278359.c1874632389@nixpkgs.nixlore.dev>
In-Reply-To: <278359@nixpkgs.nixlore.dev>
References: <278359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278359#issuecomment-1874632389
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As of 18 months ago, this project [switched to another repository](https://chromium.googlesource.com/chromiumos/platform/crosvm/+/ed7d455a4364671d8dfaf2d3e65d25128861f650).

They switched the development repo.  We package the Chrome OS release versions, since they presumably get QAd and stuff. These branches are still created in the old repository, presumably due to some automation having not been updated.  If you look, you'll see that the release we have is far more recent than 18 months old, and lives in that repository.

> I turned on all the features that were listed in [Cargo.toml](https://chromium.googlesource.com/crosvm/crosvm/+/refs/heads/main/Cargo.toml) as working on both aarch64 and x86_64.

crosvm features are in varying states of working, sometimes require hacks to even build (although it seems like that's not so much the case at the moment), and sometimes are Chrome OS or Android-specific.  I don't think it makes sense to turn them all on by default, but I'm happy for any particular one to be turned on if somebody has a use case for it.
