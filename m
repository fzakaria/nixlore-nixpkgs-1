From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Mon, 26 May 2025 03:22:14 +0000
Message-ID: <385143.r2867129712@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#pullrequestreview-2867129712
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

While I think this idea has merit, I agree with @ElvishJerricco and @K900 that this probably shouldn’t be in-tree.

> The added user support issues. To be honest, I don't think this is a problem. The description warnings are already largely dissuasive enough that people asking for support with a desync could just not see an answer and that'd be fine.

This alone is a reason we shouldn’t have this in-tree — people will use it in crazy ways, things *will* break, and the people who handle user support will regret that this was ever merged. I do not think descriptions are enough; we should just not be supplying users with footguns *at all*, no matter how useful.

Of course, nothing is stopping people from pulling this into their own configs — that’s the beauty of NixOS, after all — I just don’t think we should be adding new footguns, no matter how many past options we now wish were never added.
