From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] musly: add patches for FFmpeg 7, C++17, and external deps; kissfft: build with CMake; libresample: 0.1.3 -> 0.1.4-unstable-2024-08-23
Date: Fri, 23 Aug 2024 04:11:54 +0000
Message-ID: <332035.c2306155768@nixpkgs.nixlore.dev>
In-Reply-To: <332035@nixpkgs.nixlore.dev>
References: <332035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332035#issuecomment-2306155768
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `libresample` Meson patch has been [provisionally accepted upstream](https://github.com/minorninth/libresample/pull/8#issuecomment-2267148311) and I’m just waiting on final review. As soon as a new release is tagged I’ll update the package and drop the patches we have here. So there shouldn’t be any ongoing maintenance cost there and the new build system has already been incorporated into the Debian package.

The `kissfft` one I also sent a PR for, but no idea if or when it will be merged. It’s a one line patch that is smaller than the patch we were having to carry for the Make build system, so I think it’s fine.

The `musly` ones… yeah, no argument there. Upstream hasn’t done anything in half a decade, so it’s very unlikely the patches will require any ongoing maintenance cost. I have no idea if they’ll merge my PR or not. Given that it was already broken with a newer C++ standard and FFmpeg 4 is very close to completely removed from Nixpkgs now the alternative would probably be to drop the leaf package. Since the patches are already written and @ggPeti has been responsive as a maintainer I don’t think there’s any need to consider doing that at the present juncture, but I wouldn’t stand in the way of its removal either.

The branch name is a [Jujutsu](https://github.com/martinvonz/jj) change ID and makes pushing out changes a lot easier for me. I know I’m not the only Nixpkgs contributor using Jujutsu, although I may be the most prolific. Agreed that they don’t make for fantastic merge commit subject lines, but scanning the merge log of Nixpkgs is kind of hopeless anyway, and I’ve seen many merged PRs with manually‐written branch names that are somewhere between unhelpful and actively inaccurate. The PR title is included in the second line of the merge commit messages, which is a much more sensible way to browse the merge history, but I do wish that GitHub would include it in the subject line instead. If you’re implacably opposed I can attach another branch name, but it would require closing this PR and opening another so I’m not sure it’s exactly worth it.
