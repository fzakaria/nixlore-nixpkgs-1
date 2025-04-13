From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] signal-desktop: add apple emojis
Date: Sun, 13 Apr 2025 22:05:37 +0000
Message-ID: <345265.c2800146276@nixpkgs.nixlore.dev>
In-Reply-To: <345265@nixpkgs.nixlore.dev>
References: <345265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345265#issuecomment-2800146276
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the emoj display issue has the same root cause as #364993, that is, it's caused by locale settings. The noto emoji patch creates files with emojis as their filename, e.g., `images/nixpkgs-emoji/😀` – this relies on UTF-8 locale being set while retrieving them from filesystem. I've checked that when I start signal with
```shell
LC_CTYPE=C signal-desktop
```
the emojis are broken while they work correctly with my default `en_US.UTF-8`.
