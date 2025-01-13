From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap: use correct cross golang cross compiler
Date: Mon, 13 Jan 2025 22:34:18 +0000
Message-ID: <373364.c2588366099@nixpkgs.nixlore.dev>
In-Reply-To: <373364@nixpkgs.nixlore.dev>
References: <373364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373364#issuecomment-2588366099
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The issue is with the attributes being pulled out of go, e.g. GOOS. Those can't be spliced, can they?

right, those can't be spliced. i had checked that with aarch64 though, and didn't see any difference:
```
$ nix eval -f . pkgsCross.aarch64-multiplatform.go.GOARCH
"arm64"
$  nix eval -f . pkgsCross.aarch64-multiplatform.pkgsBuildHost.go.GOARCH
"arm64"
```
