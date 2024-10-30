From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wrangler
Date: Wed, 30 Oct 2024 06:25:23 +0000
Message-ID: <352287.c2445972580@nixpkgs.nixlore.dev>
In-Reply-To: <352287@nixpkgs.nixlore.dev>
References: <352287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352287#issuecomment-2445972580
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `musl` and making `autoPatchelfHook` conditional:
```
lib.optionals (stdenv.isLinux) [ autoPatchelfHook ];
```
restores basic darwin functionality.
Checking X11 now.
