From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: ignore beta versions in updateScript
Date: Mon, 16 Dec 2024 20:30:31 +0000
Message-ID: <365538.c2546668088@nixpkgs.nixlore.dev>
In-Reply-To: <365538@nixpkgs.nixlore.dev>
References: <365538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365538#issuecomment-2546668088
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at [`generic-updater.nix`:59](https://github.com/NixOS/nixpkgs/blob/e83abe23cb19510523603f7609703037a484e444/pkgs/common-updater/generic-updater.nix#L59) I see that the `-q`, `-E`, and `-e` options are passed to grep.
According to `grep(1)` (I might be looking at the wrong one) the `-e` _"option can be used to protect a pattern beginning with “-”."_

From my possibly too simplistics tests (see below) the '-BETA.*` regular expression should work just fine.
```bash
% export tag=2.02.00-BETA-3
% grep -E -e '-BETA.*' <<< "$tag"
2.02.00-BETA-3
```
I ask further, because I'm interested in deepening my understanding of the generic updater 🙂
