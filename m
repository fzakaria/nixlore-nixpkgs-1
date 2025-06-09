From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: nextcloud-occ no longer works with envvars
Date: Mon, 09 Jun 2025 14:40:32 +0000
Message-ID: <412675.c2956001998@nixpkgs.nixlore.dev>
In-Reply-To: <412675@nixpkgs.nixlore.dev>
References: <412675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412675#issuecomment-2956001998
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Luckily there doesn't seem to be many cases of envvars in occ command

Unfortunately this is not true, as any system (config.php) option can be set through env vars with `NC_` prefix: https://github.com/nextcloud/server/blob/f25d66008b7af7291b78521708f76bc9da6f2365/lib/private/Config.php#L249-L258

> On top of that, I'm not a big fan of that approach anyways

I fully agree. It should also be possible to pipe the password to the occ command (and I suppose this will work in any place where a value is taken from stdin or env).
