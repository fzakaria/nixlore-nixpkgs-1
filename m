From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgres service module blocks WAL restoration
Date: Fri, 25 Oct 2024 20:00:27 +0000
Message-ID: <346886.c2438694027@nixpkgs.nixlore.dev>
In-Reply-To: <346886@nixpkgs.nixlore.dev>
References: <346886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346886#issuecomment-2438694027
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absolutely ill update with POC.

That being said, in my experience doing a PITR the databases stay on read only mode while WAL is replaying to prevent issues while the databases are recovering.

The base backup is usually restored, opened in read only mode, the WAL replays and then the databases open in write mode.
