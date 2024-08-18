From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin shows `install: skipping file '/dev/fd/63', as it was replaced while being copied` when building derivations
Date: Sun, 18 Aug 2024 12:01:01 +0000
Message-ID: <335016.c2295235988@nixpkgs.nixlore.dev>
In-Reply-To: <335016@nixpkgs.nixlore.dev>
References: <335016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335016#issuecomment-2295235988
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's commit c47a1e701df7f00352b8cf401fa79c0d2f5fcc59
Pinging @LeSuisse in case he has an idea.

It looks like `install` on linux is fine with this idea, but macos is not:
```
install -m 0600 <(export) /tmp/foo.install
install: /dev/fd/11: Inappropriate file type or format
```
(the file is never created, so if anything uses the env vars, it's very likely broken now)
