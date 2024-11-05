From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xcrun` shadows macOS development tools in `/usr/bin` in development shells
Date: Tue, 05 Nov 2024 18:04:58 +0000
Message-ID: <353875.c2457845793@nixpkgs.nixlore.dev>
In-Reply-To: <353875@nixpkgs.nixlore.dev>
References: <353875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353875#issuecomment-2457845793
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could fix this by, e.g., implementing a fallback where, if we cannot find a tool but otherwise would have found it in `/usr/bin` (indicating that `/usr/bin` is on the `$PATH`, so we’re presumably not in a hermetic build but some kind of development shell), we instead search for the tool inside a native toolchain and execute that.

This sounds fine to me, but maybe add an env var to force the hermetic behavior even if we're in a dev shell?
