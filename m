From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Don't stop systemd-{networkd,resolved,udevd} on config switch
Date: Wed, 08 Jan 2025 18:38:54 +0000
Message-ID: <372196.c2578365682@nixpkgs.nixlore.dev>
In-Reply-To: <372196@nixpkgs.nixlore.dev>
References: <372196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372196#issuecomment-2578365682
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While we're at it, I wonder if the `restartTriggers` in `udevd` and `resolved` should be `reloadTriggers` instead. `man systemd-resolved` indicates that should work for `resolved`, but it's less clear for `udevd`. And it looks like the `networkd` module is probably already differentiating the two types of triggers correctly.

Yeah, I'm not sure about udevd either - apparently it requires a custom invocation via `udevadm` to reload the triggers... but resolved seems very safe. I'll do that and leave udevd to a braver soul to investigate!
