From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: use correct cross golang cross compiler
Date: Mon, 13 Jan 2025 22:36:27 +0000
Message-ID: <373364.c2588369881@nixpkgs.nixlore.dev>
In-Reply-To: <373364@nixpkgs.nixlore.dev>
References: <373364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373364#issuecomment-2588369881
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-openbsd cross (from x86_64-linux) seems not to be sensitive to `pkgsBuildHost.go` v.s. normal `go` for the attrs either.

```
$ nix eval -f . pkgsCross.x86_64-openbsd.pkgsBuildHost.go.GOARCH
"amd64"
$ nix eval -f . pkgsCross.x86_64-openbsd.go.GOARCH
"amd64"
$ nix eval -f . pkgsCross.x86_64-openbsd.go.GOOS
"openbsd"
$ nix eval -f . pkgsCross.x86_64-openbsd.pkgsBuildHost.go.GOOS
"openbsd"
```
