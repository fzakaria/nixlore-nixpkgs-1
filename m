From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest nixos unstable fails to build udev-rules
Date: Sun, 20 Oct 2024 12:58:04 +0000
Message-ID: <349975.c2424948169@nixpkgs.nixlore.dev>
In-Reply-To: <349975@nixpkgs.nixlore.dev>
References: <349975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349975#issuecomment-2424948169
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very interesting, and removing that line does absolutely nothing on my side. This line is years old, I can dug the reason from old configs but it has been in core for so long the issue it fixed is probably long fixed somewhere else.

And also, it's in core/default, meaning it's in all my machines. Including the laptop which builds correctly.

The rev it started failing: `4c2fcb090b1f3e5b47eaa7bd33913b574a11e0a0`
Where it still worked: `5633bcff0c6162b9e4b5f1264264611e950c8ec7`

The [commit where this was introduced](https://git.sr.ht/~pimeys/nixos/commit/634177b4c237b2820da3496b8bee2e8297391b2b) was in 2021, with a very helpful commit message:

> Fix nix store, set default branch for git

And the setting was then called `sandboxPaths`. Probably nix was broken then and this fixed something...
