From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tectonic-unwrapped
Date: Mon, 24 Mar 2025 03:31:29 +0000
Message-ID: <392552.c2746792266@nixpkgs.nixlore.dev>
In-Reply-To: <392552@nixpkgs.nixlore.dev>
References: <392552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392552#issuecomment-2746792266
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I think we are already running on clang.~~ (not true, see below). Turns out the previous fix only delays the problem. We will have to either:
- switch upstream's master (which breaks our current wrapper, and [my fix is still pending upstream](https://github.com/tectonic-typesetting/tectonic/pull/1131)), or
- backport https://github.com/tectonic-typesetting/tectonic/pull/1202

Let's try and see if we can backport https://github.com/tectonic-typesetting/tectonic/pull/1202 cleanly...

**Update:**
- unfortunately the patch does _not_ apply cleanly... This will take some time to resolve then...
- turns out the patch **does apply** with ~~some trivial whitespace tweaks~~ cherry-picked commits! See: #392621
