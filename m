From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] choose-gui: fix build
Date: Wed, 13 Nov 2024 00:02:55 +0000
Message-ID: <355550.c2471918880@nixpkgs.nixlore.dev>
In-Reply-To: <355550@nixpkgs.nixlore.dev>
References: <355550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355550#issuecomment-2471918880
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pin won’t work, as this SDK pattern is deprecated. I doubt this fixes any build. Both the build failure report and the build success report in this PR are on `aarch64-darwin`, which defaults to the macOS 11 SDK already. (That said, the default SDK for `x86_64-darwin` will only be 11.3 in 25.05; `master` is still 24.11.)

If it is truly necessary to fix the build on `x86_64-darwin`, then please replace the input with `apple-sdk_11`, but I highly doubt this addresses any issue. Also, I suspect the `-arch` argument is necessary.
