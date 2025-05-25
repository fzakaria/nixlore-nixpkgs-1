From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 25 May 2025 17:28:36 +0000
Message-ID: <385143.c2907959999@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2907959999
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it's decided that this PR will be one big squash commit, then I guess these points will be moot. But I don't think it should be that way and I think most other nixpkgs committers agree with me. And in that case the branch history needs to be clean.

There is literally nothing I could split into commits. I can squash it all now and then we merge, but it'd make no sense. Literally the only thing that could be split into commits would be the extension function type; everything else is an atomic change that'd make no sense to split.

> It is still more state and more impurity. Being of the same kind doesn't make it zero. And it's not exactly of the same kind anyway. These are not listed in nix-channel --list, for instance. You don't manage them with the same mechanism or knowledge.

Changes to the configuration are not listed in `nix-channel --list` either. I agree it'd be great to have a single comprehensive solution to find the source of old generations, but it's not actually something we have already, so introducing desyncs we would not lose anything.

This being said, I do think we could add something like `nixos-version --sources` that'd list both desyncs and channel versions. And even the git configuration hash, if the configuration.nix is in a git repo. This would allow people to actually find which versions they're running on. But that change is orthogonal to this, as we already have no way to associate generations to channels or configuration versions.

> Even if that's correct, which I doubt, I think the desync concept would be a small niche within that subset.

Maybe that's true, but it probably should not. I've been using nixos for something like 9 years without desyncs. A year ago I introduced alerting when my auto-upgrades failed. That scared me enough to actually spend the effort implementing desyncs — I would never have guessed that my software was sometimes several weeks old due to various packages failing to build. Several weeks is enough for attackers to get to my system and use known vulnerabilities. I'm lucky I was never attacked, or maybe I was just saved by the fact that nixos is still niche enough that attackers don't care about it.

I do think that, especially if nixos becomes more widespread, we have some solution to handle this issue that security issues are blocked by any failing package. Desyncs is definitely not the best solution, but it's AFAICT the only one we can implement without very deep and significant changes to nix, that would likely be worse in "impurity" than desyncs are.

> Should this be in nixpkgs at all?

I think there's something I don't understand. Can you give me an example for how desyncs could lead to negative side effects?

I can read three arguments against:
- The added maintenance cost. This is the one I understand most. However, considering the auto-upgrade module seems to be edited roughly once a year for non-treewide/trivial changes, I don't think maintenance would be significantly increased.
- The added user support issues. To be honest, I don't think this is a problem. The description warnings are already largely dissuasive enough that people asking for support with a desync could just not see an answer and that'd be fine.
- A system breaking due to "mismatched" nixpkgs versions. My 4-months experiment with matrix-synapse and home-assistant is running with python packages, which AFAIK is the worst related to impurity. Yet everything has been working flawlessly for 4 months on my systems. Sure we can't be sure it will forever be fine, but any theoretical issue already raised would require a combination of both a changed module that does evaluate fine, and a corresponding package that stops to build at the same time. And for the issue to be alive at a time hydra performs a channel bump. On the other hand, in way more frequent situations, security issues are being left live on machines due to missed updates.
