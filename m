From: "sky1e" <sky1e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrc-get: Install shell completions
Date: Thu, 02 May 2024 20:50:22 +0000
Message-ID: <308055.c2091531440@nixpkgs.nixlore.dev>
In-Reply-To: <308055@nixpkgs.nixlore.dev>
References: <308055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308055#issuecomment-2091531440
X-GitHub-Login: sky1e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have pushed a change to use `stdenv.hostPlatform.emulator` to run the built binary. This should be transparent if building natively, and if building cross, handle most cases. If an emulator for the build platform doesn't exist then it gives up on producing shell completions. Though in my testing I didn't find a platform that succeeded in cross-compiling, but didn't have emulation. In particular, cross-compiling for `x86_64-darwin` from `x86_64-linux` yields an infinite recursion error, but it does so prior to these changes.
