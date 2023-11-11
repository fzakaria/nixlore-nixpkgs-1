From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_mpvScripts.simple-mpv-webui:_2.1.0_=E2=86=92_3.?= =?utf-8?q?0.0?=
Date: Sat, 11 Nov 2023 23:33:34 +0000
Message-ID: <266505.c1806943717@nixpkgs.nixlore.dev>
In-Reply-To: <266505@nixpkgs.nixlore.dev>
References: <266505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266505#issuecomment-1806943717
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I found a *much* nicer way to support directory-packaged scripts in `buildLua`... but that requires dealing with a bit of technical debt (already :sweat:)
[long story] short, some upstreams don't comply with mpv's documented script locations, which I hadn't considered when first designing `buildLua`, and I had made those drv cope by using the (unintended) fact that `scriptPath` was expanded by the shell in `installPhase`

Anyway, that turned out to be a terrible idea, so I made a proper solution in #266926; the first two commits from it are in this PR, so it should be merged before this one.

[long story]: https://github.com/NixOS/nixpkgs/pull/266926#issue-1989150943
