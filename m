From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmic-qt: build from Git source to avoid mutable tarball
Date: Sun, 19 May 2024 23:19:22 +0000
Message-ID: <312997.r2065162380@nixpkgs.nixlore.dev>
In-Reply-To: <312997@nixpkgs.nixlore.dev>
References: <312997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312997#pullrequestreview-2065162380
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unclear to me why cimg was not needed in buildInputs before, but it is now.

The tarball also includes `CImg.h` and now it no longer does, hence the need for the build input

I do still hate that the build system requires more than just the header and shared object for libgmic (although it _does_ also use both and still links to it...), but this looks like a reasonable enough hack (I hate having to use the bespoke tarballs anyway... only trouble for `gmic` package itself is the stdlib has a bootstrap problem so we still have to download that prebuilt header which could change too)

I left one comment but otherwise this looks good, thank you!
