From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Fri, 25 Apr 2025 11:25:44 +0000
Message-ID: <399404.c2830151398@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2830151398
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, another thing I found:

Try using the fetcher on `mx-puppet-discord`'s lockfile.
(do note that it has been marked as broken because it wanted to use the now removed nodejs_18)

The lockfile has some lines with the following resolution value:
```
  resolution: "@mx-puppet/better-discord.js@npm:12.5.1::__archiveUrl=https%3A%2F%2Fgitlab.com%2Fapi%2Fv4%2Fprojects%2F35796068%2Fpackages%2Fnpm%2F%40mx-puppet%2Fbetter-discord.js%2F-%2F%40mx-puppet%2Fbetter-discord.js-12.5.1.tgz"
```

which the fetcher cannot handle
