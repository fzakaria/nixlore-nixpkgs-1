From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: fix build if pythonSupport is enabled
Date: Sun, 19 Jan 2025 14:08:24 +0000
Message-ID: <372655.c2600877154@nixpkgs.nixlore.dev>
In-Reply-To: <372655@nixpkgs.nixlore.dev>
References: <372655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372655#issuecomment-2600877154
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if plpython3u can be built on its own or if it requires to build the whole of postgres to just extract the module in the end.

Yeah, that's exactly what happens, just tried. So that part won't work.

I'd still be great if we could find a way to add available python packages to the whole thing without needing to rebuild all of postgresql all the time. Maybe something like `postgresql.with { packages = ps: [ ps.pg_cron ...]; python = ps: [ ps.pysomething ];` }. We could probably default to enable python once `python = ..` is passed in there.
