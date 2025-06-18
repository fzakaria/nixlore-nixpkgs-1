From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.copilot: Switch to copilot-language-server to copilot-language-server-fhs
Date: Wed, 18 Jun 2025 11:41:50 +0000
Message-ID: <405663.c2983854385@nixpkgs.nixlore.dev>
In-Reply-To: <405663@nixpkgs.nixlore.dev>
References: <405663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405663#issuecomment-2983854385
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well... that's sad... I guess we need some `isDarwin` logic and select either one depending on platform then.

That one is on me... I wasn't aware that FHS environments are unavailable on darwin systems (I don't own one myself).

I can either:
- remove the darwin listings from `meta.platforms` in the fhs version,
- or keep them and check if it is a darwin system
  - linux: use the `buildFHSEnv` logic
  - darwin: point to the "normal" package, the non `-fhs` version

I am not sure which approach is better, i.e., is wanted by nixpkgs. If looking at `vscode` for example, they just plainly say fhs packages don't support darwin and that's it. But since the copilot-ls is a dependency, I was wondering if it would be better to make it more agnostic to the package maintainers, so they don't have to take care of that...
