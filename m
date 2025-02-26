From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [24.11] xonsh 0.19.1 -> 0.19.2
Date: Wed, 26 Feb 2025 10:47:55 +0000
Message-ID: <382284.c2684600959@nixpkgs.nixlore.dev>
In-Reply-To: <382284@nixpkgs.nixlore.dev>
References: <382284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382284#issuecomment-2684600959
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for updating the package. But please keep in mind:

1. Use `git cherry-pick -x ...` when backporting to the stable branch so that we get a the reference to the original commit.
2. Separate functional from non functional changes. The `xonsh: use addBinToPathHook` commit sounds like a small functional change (less than 10 lines), but it is bundled with a full reformat of the Nix expression, leading to a 247 line diff. Next time do the reformatting as a separate commit.
