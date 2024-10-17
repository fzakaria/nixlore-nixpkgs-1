From: "yuanw" <yuanw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Enable darwin builds for some packages depending on mesa
Date: Thu, 17 Oct 2024 16:19:22 +0000
Message-ID: <349186.c2419978286@nixpkgs.nixlore.dev>
In-Reply-To: <349186@nixpkgs.nixlore.dev>
References: <349186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349186#issuecomment-2419978286
X-GitHub-Login: yuanw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, I had a look and the ones that just depend on `libGL` should probably be fine, but the ones that pull in both `libGL` and `libX11` are wrong – they’ll need `libGLX` (which is indeed Mesa on Darwin). I suspect, however, that `libX11` should probably be conditional on platform and that these packages can actually work with native OpenGL on macOS.

@emilazy thank you for review the PR. So is the current change sane? or should i roll back some of changes ?
