From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-cursor: cleanup, 1.0.0 -> 2.0.0
Date: Sun, 08 Jun 2025 16:43:37 +0000
Message-ID: <415064.c2954169871@nixpkgs.nixlore.dev>
In-Reply-To: <415064@nixpkgs.nixlore.dev>
References: <415064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415064#issuecomment-2954169871
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking this as a draft since I don't really like packaging the 4 cursor themes for 2 reasons:
- If I want just one of these, I have no option but to override with `postInstall` to do cleanup
- If I had to override the theme colour with my own hex codes, I'll have to override the `bitmaps` attribute by somehow building it on my own.

I much prefer exposing a few override-able attributes like `base-color`, `outline-color`, `background-color` that's passed down to [`cbmp`](https://github.com/ful1e5/cbmp) in the `buildPhase`. This way, the user can configure the colours however, as well as just have one cursor package.

I'm still trying this out, but `cbmp` requires the internet for some reason (even without using puppeteer, which the docs explicitly mentioned needing internet for). Putting this up early as a draft if anyone wants to discuss.
