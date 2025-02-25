From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop.keytar: build against electron's node headers
Date: Tue, 25 Feb 2025 13:02:35 +0000
Message-ID: <384979.c2681916040@nixpkgs.nixlore.dev>
In-Reply-To: <384979@nixpkgs.nixlore.dev>
References: <384979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384979#issuecomment-2681916040
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record: the other place `electron.headers` is being used is in https://github.com/NixOS/nixpkgs/pull/362637.

There, I add `--ignore-scripts` to npmFlags to not trigger any native builds, then unpack the headers to a directory, set it as `npm_config_nodedir` and then do `npm rebuild`. This is pretty ugly but at least somewhat understandable.

The solution in this PR not only very hacky, but also not obvious at all, even if it's pretty short.

I have some alternative ideas but I'll think them through before writing much more

---

It's pretty obvious that having `electron.headers` converted to something like `electron.headers-unpacked` is a good QOL improvement, so ideally we would have something like that directly on the electron packages.
Maybe even renaming `electron.headers` to `electron.headers-tar` and having `electron.headers` be the unpacked version.
