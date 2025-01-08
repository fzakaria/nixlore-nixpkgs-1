From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Don't stop systemd-{networkd,resolved,udevd} on config switch
Date: Wed, 08 Jan 2025 18:29:06 +0000
Message-ID: <372196.r2537891357@nixpkgs.nixlore.dev>
In-Reply-To: <372196@nixpkgs.nixlore.dev>
References: <372196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372196#pullrequestreview-2537891357
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While we're at it, I wonder if the `restartTriggers` in `udevd` and `resolved` should be `reloadTriggers` instead. `man systemd-resolved` indicates that should work for `resolved`, but it's less clear for `udevd`. And it looks like the `networkd` module is probably already differentiating the two types of triggers correctly.
