From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] okonomiyaki: Mark as broken on Python 3.12
Date: Sun, 26 May 2024 06:10:12 +0000
Message-ID: <314561.c2132080101@nixpkgs.nixlore.dev>
In-Reply-To: <314561@nixpkgs.nixlore.dev>
References: <314561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314561#issuecomment-2132080101
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > some due to deprecated unittest.assertRaisesRegexP and some for other reasons.
> 
> Is it just a problem with the test code? Or is it also a problem with the library itself? If only the test code is incompatible with python312, then I would suggest disabling the test.

There are three problems.
- The dependency zipfile2 is broken so it won’t build anyway.
- Tests with assertRaisesRegexP fail.
- And if you fix those additional tests fail.

If it was only the problem that assertRaisesRegexP is deprecated I would’ve provided a patch to replace it with assertRaisesRegex.
The additional errors for failed tests are in the attached log file but since it won’t build without zipfile2 anyway I didn’t felt like looking into them and reported all of the issues upstream.
