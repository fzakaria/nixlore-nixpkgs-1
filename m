From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: backport upstream memory safety fix
Date: Mon, 07 Jul 2025 11:54:15 +0000
Message-ID: <423179.c3044695918@nixpkgs.nixlore.dev>
In-Reply-To: <423179@nixpkgs.nixlore.dev>
References: <423179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423179#issuecomment-3044695918
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has this been merged upstream yet? A link to the source of the patch and where to track its progress would be good.

This patch looks larger than it needs to be. Assuming the issues are use-after-free, then calling `sb_free(&buffer);` after `savable_comment_add (...);` (instead of before) should be all that is needed to fix this, likely no need to introduce that extra intermediary variable. But then again these issues are inherently finnicky, especially if they only sometimes happen. That said, if this ends up the official patch then i'll accept whatever upstream decides to merge.
