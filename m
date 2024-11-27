From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lnav: add a few missing dependencies
Date: Wed, 27 Nov 2024 21:36:35 +0000
Message-ID: <357675.c2504805986@nixpkgs.nixlore.dev>
In-Reply-To: <357675@nixpkgs.nixlore.dev>
References: <357675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357675#issuecomment-2504805986
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to ofBorg eval being slow as heck, its Darwin builders are currently also too slow to rely on.

Even if it worked, it's not immediately obvious whether a build failing is a regression or not; we have many many packages that don't eval or build on Darwin.

Please also note that Darwin is a tier 2 platform (https://github.com/NixOS/rfcs/pull/46), so support is more of a best-effort sort of thing. It's not unexpected that it breaks every now and then.

If you'd like, you can add yourself to the package's maintainers in order to be pinged to review future PRs. Most people who contribute to Nixpkgs don't have a mac, so it's good to have some variety in that regard.

The fix for this should be trivial: Make the dep optional and disabled when `stdenv.isDarwin`.
