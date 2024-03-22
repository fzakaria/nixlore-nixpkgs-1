From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: awscli2
Date: Fri, 22 Mar 2024 13:39:03 +0000
Message-ID: <298023.c2015130710@nixpkgs.nixlore.dev>
In-Reply-To: <298023@nixpkgs.nixlore.dev>
References: <298023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298023#issuecomment-2015130710
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello
Thank you for reporting the issue.

Indeed, I have a PR to upgrade awscli2 to 2.15.29 whose the build is failing now after rebasing it with master: https://github.com/NixOS/nixpkgs/pull/296007

Looks like the issue could be caused by this python-updates PR merged into staging branch: https://github.com/NixOS/nixpkgs/pull/294305/files (and then merged into master yesterday: https://github.com/NixOS/nixpkgs/pull/295458)

Looks like [python-dateutil being updated to 2.9.0.post0](https://github.com/NixOS/nixpkgs/commit/d20601a40dc8c8959d915ce19102ff261ece21ee) could be the cause.
I will take a look.
