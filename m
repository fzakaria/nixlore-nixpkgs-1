From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: manaplus
Date: Wed, 18 Dec 2024 22:25:45 +0000
Message-ID: <354289.c2552386257@nixpkgs.nixlore.dev>
In-Reply-To: <354289@nixpkgs.nixlore.dev>
References: <354289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354289#issuecomment-2552386257
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not a C++ person, I have no idea why there'd be a GLIBCXX mismatch for libjack2

That was due to a stdenv mismatch. Manaplus was being built with an old gcc11 for whatever reason (I guess old gcc was more permissive), but the dependencies are built with the current gcc13 stdenv. I think libstdc++ had an ABI break somewhere between gcc11 and gcc13, so that's why you were seeing the link error.
