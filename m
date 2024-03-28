From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lib: fix restart/reloadTriggers when passing paths
Date: Thu, 28 Mar 2024 00:26:36 +0000
Message-ID: <298983.c2024194559@nixpkgs.nixlore.dev>
In-Reply-To: <298983@nixpkgs.nixlore.dev>
References: <298983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298983#issuecomment-2024194559
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, on the one hand, I think the expected use of `restartTriggers` is to have a changed store path trigger a unit restart, so I think `concatStringsSep " " config.restartTriggers` is sufficient for the expected use case.

However, this code handles *more* cases, and isn't problematically complicated. So I don't see a reason not to do it this way. I think the PR is good as is.
