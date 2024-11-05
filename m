From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xcrun` shadows macOS development tools in `/usr/bin` in development shells
Date: Tue, 05 Nov 2024 18:19:37 +0000
Message-ID: <353875.c2457871245@nixpkgs.nixlore.dev>
In-Reply-To: <353875@nixpkgs.nixlore.dev>
References: <353875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353875#issuecomment-2457871245
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a patch to fix this. It only falls back to the native toolchain if `/usr/bin` is in the path.

> This sounds fine to me, but maybe add an env var to force the hermetic behavior even if we're in a dev shell?

Even if `/usr/bin` is on the path? I think it would be surprising behavior that `/usr/bin/ls` should work but not `/usr/bin/git`, which is a stub that (more or less) invokes `xcrun git`.
