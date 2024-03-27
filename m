From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lib: fix restart/reloadTriggers when passing paths
Date: Wed, 27 Mar 2024 04:54:11 +0000
Message-ID: <298983.c2021930984@nixpkgs.nixlore.dev>
In-Reply-To: <298983@nixpkgs.nixlore.dev>
References: <298983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298983#issuecomment-2021930984
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignoring integers and nested lists should be fine for all services in nixpkgs, but it is still a breaking change. Using an absolute non-store path has no use, but I can think of situations where someone might want to use numbers as restart or reload triggers. Let's avoid changing the behavior too much. I'll update the PR and wait for the systemd maintainers to comment.
