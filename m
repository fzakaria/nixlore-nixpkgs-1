From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Mon, 14 Oct 2024 11:52:21 +0000
Message-ID: <344665.c2410989512@nixpkgs.nixlore.dev>
In-Reply-To: <344665@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#issuecomment-2410989512
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm also wondering whether LD etc would be better set as environment variables in stdenv. Would you be interested in exploring that as followup? It would likely fix other packages with similar problems.

I can look into this. I see a couple of packages that use `"CC=${stdenv.cc.targetPrefix}cc"`. The problem is that packages also use `export CC=$CC_FOR_BUILD`. So with the cross-compilation issues this might not be a clear win.
