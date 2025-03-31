From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.05_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 31 Mar 2025 19:54:47 +0000
Message-ID: <393359.c2767253982@nixpkgs.nixlore.dev>
In-Reply-To: <393359@nixpkgs.nixlore.dev>
References: <393359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393359#issuecomment-2767253982
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I've held my tongue about it for the most part but this is starting to get ridiculous. The new style of packaging for 2.26+ is not good and we need to get rid of it. We certainly can't make it the default for 25.05. It is not acceptable to have this enormous bundle of complicated code that only you and roberth seem to have any understanding of. The way this code works goes against nixpkgs norms, and it ends up having to emulate ordinary functionality like the overriding functions. This style of packaging *creates no tangible benefit for nixpkgs*, and costs us significantly in maintainability. It's already been shown to be broken a couple of times, and thankfully those breakages have been fixed, but the fact that only you two have the knowledge or ability to do that is a massive problem. The fact that it's been broken multiple times already does not inspire confidence that it won't be found broken in new ways going forward. I believe #393509 should be merged.

Even if we want Nix to be subpackaged like this, I'm fairly convinced that could be done with a *drastically* simpler implementation, and the ball of complexity you guys have vendored from the Nix repo is excessive and unfit. At the end of the day, this is a nixpkgs / NixOS maintenance problem. Nixpkgs maintainers are harmed by the new packaging and nixpkgs will struggle to meet users' expectations because of it.
