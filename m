From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.reflex: disable flaky test
Date: Sun, 06 Jul 2025 20:24:06 +0000
Message-ID: <423001.c3042510837@nixpkgs.nixlore.dev>
In-Reply-To: <423001@nixpkgs.nixlore.dev>
References: <423001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423001#issuecomment-3042510837
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can this be reported upstream?
> 
> I'm checking if an update will fix it first. That may trigger a large fanout due to also updating `python3Packages.click`.

Looks like it was rewritten in the next release along with a substantial amount of code. But the update requires updating both `python3Packages.click` (massive fanout via   flask, black, magic-wormhole, mitmproxy, typer, and flit-core) `granian` (possibly large fanout).

Can we just apply the simple fix for now and deal with that massive project later? This is to fix `nixpkgs-review` for, ultimately, `duckdb` 

UPDATE: Updating `click` directly affects 11977 packages, and I have no idea of the fanout past that. We'd be well into staging territory.
