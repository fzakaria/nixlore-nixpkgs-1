From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caligula: init at 0.4.5
Date: Wed, 08 May 2024 09:33:16 +0000
Message-ID: <310023.c2100167173@nixpkgs.nixlore.dev>
In-Reply-To: <310023@nixpkgs.nixlore.dev>
References: <310023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310023#issuecomment-2100167173
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it has that bug that prevents it from being used on disks in MacOS Sonoma

is that a bug upstream? or indirectly introduced by this package, specifically?

> Wonder if it's possible to mark those versions as broken for now?

That seems to be possible. From the manual:

> If a program ought to work on a certain platform, but doesn’t, the platform should be included in `meta.platforms`, but marked as broken with e.g. `meta.broken = !hostPlatform.isWindows`.

I didn't include `meta.platforms` because i didn't understand it (and my attempts at using it resulted in build failures), but i looked through some other packages now and found out how to actually use it lol. I can add the correct platforms and also mark it as broken on darwin
