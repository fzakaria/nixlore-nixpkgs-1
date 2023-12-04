From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pjsip: 2.13.1 -> 2.14
Date: Mon, 04 Dec 2023 18:39:06 +0000
Message-ID: <264842.c1839247840@nixpkgs.nixlore.dev>
In-Reply-To: <264842@nixpkgs.nixlore.dev>
References: <264842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264842#issuecomment-1839247840
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not really confident backporting the patch for CVE-2023-38703 because it's heavily locking-related and therefore interacts with all sorts of remote parts of the code that I won't be aware of.

Yep, I took a look at Asterisk which has a vendored pjsip but it seems they did not try to patch it either (yet?). They have an open issue to bump to 2.14 (https://github.com/asterisk/asterisk/issues/406). It appears their initial "naive" attempt resulted in failing tests.

For the time being maybe we should add a `knownVulnerabilities` on `pjsip` for the stable releases?
