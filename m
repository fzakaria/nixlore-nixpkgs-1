From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mupdf: 1.23.0 -> 1.23.5; only build and install shared libraries
Date: Sun, 15 Sep 2024 01:24:57 +0000
Message-ID: <261113.c2351273407@nixpkgs.nixlore.dev>
In-Reply-To: <261113@nixpkgs.nixlore.dev>
References: <261113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261113#issuecomment-2351273407
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright I've tried everything I could, so just writing my thoughts here in case someone has an idea.
pymupdf is broken on master because somehow when mupdf builds with ocr enabled, pkg-config is not able to find leptonica.
You can tell the compiler (USE_SYSTEM_LEPTONICA=no) to build with the thirdparty leptonica included, but somehow the build of pymupdf will fail with a circular import error. So I'm guessing that something else needs to be done for the build to actually work.
The best would be to have pkg-config detect leptonica, but I don't understand why it's not happening.
the build will conveniently fail quickly but the error message just points
https://github.com/ArtifexSoftware/mupdf/blob/b426d88c7f77ece0cca739af403d191066357b1f/Makethird#L57
and it's not immediately obvious that leptonica wasn't found.
I'm reaching out here as I'm guessing this is where someone more familiar with the build process than I am might be.
If everyone is busy, no worries of course.
