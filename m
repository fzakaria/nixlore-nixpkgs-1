From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: fix check without qt
Date: Mon, 17 Jun 2024 19:22:55 +0000
Message-ID: <303916.c2174251494@nixpkgs.nixlore.dev>
In-Reply-To: <303916@nixpkgs.nixlore.dev>
References: <303916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303916#issuecomment-2174251494
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arcnmx `checkInputs` were renamed to `nativeCheckInputs` a long time ago.

> Well not really, afaik the build does work normally and the package isn't broken when `enableQt = true`. It's only when building without qt in any build inputs that the test needs to be removed/disabled (you could unconditionally add it to the check inputs but that would kind of defeat most of the purpose of disabling qt and building without it).

Right I misunderstood the purpose of this PR. In anycase, for sure `checkInputs` was renamed to `nativeCheckInputs` a long time ago and the `checkInputs` attribute should be removed from this expression which could benefit from `nixfmt` as well...

Why would you object adding it unconditionally to the `nativeBuildInputs`? Makes more sense to me.
