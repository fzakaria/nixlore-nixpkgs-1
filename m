From: "gbooker" <gbooker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-unstable: xorg-server fails to build on macos
Date: Thu, 19 Dec 2024 02:08:57 +0000
Message-ID: <359772.c2552625240@nixpkgs.nixlore.dev>
In-Reply-To: <359772@nixpkgs.nixlore.dev>
References: <359772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359772#issuecomment-2552625240
X-GitHub-Login: gbooker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xquartz` does depend indeed on `xorg-server` and for many will be the only thing that uses this package.  `xorg-server` changed in unstable around 2 months ago (as stated by the OP) and now the compile fails.  The errors are on several functions with the `unw_` prefix which should be in libunwind but from what I can tell, libunwind on MacOS does not contain these functions in the header files.

The failing to compile `xorg-server` is also in 24.11.  I've been pulling the packages from 24.05 since I desire to retain `xquartz`.
