From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: fix evaluation failure when `fonts.packages` contains path
Date: Tue, 28 May 2024 00:44:23 +0000
Message-ID: <315149.c2134178827@nixpkgs.nixlore.dev>
In-Reply-To: <315149@nixpkgs.nixlore.dev>
References: <315149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315149#issuecomment-2134178827
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [1][1], `types.listOf types.package` is the semantically correct type for `programs.steam.extraPackages` and `programs.steam.fontPackages`.

Better fixes than my last proposal are to filter out non-package elements of `fonts.packages` or wrap them in packages.  I think the former is good enough to be a default value and keeps the module simple.

Another direction is to change the type of `fonts.packages` to `types.listOf types.package`.  This is a breaking change and needs more effect.

[1]: https://github.com/NixOS/nixpkgs/pull/315149#discussion_r1616315129
