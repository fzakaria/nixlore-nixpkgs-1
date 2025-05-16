From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: skip one more flaky test
Date: Fri, 16 May 2025 18:25:06 +0000
Message-ID: <407380.c2887408371@nixpkgs.nixlore.dev>
In-Reply-To: <407380@nixpkgs.nixlore.dev>
References: <407380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407380#issuecomment-2887408371
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I think this is just a load-sensitive NixOS test:
```
headscale # 2025-05-15T17:25:22Z FTL github.com/juanfont/headscale/cmd/headscale/cli/utils.go:124 > Could not connect: context deadline exceeded error="context deadline exceeded"
headscale: output: 
!!! Traceback (most recent call last):
!!!   File "<string>", line 6, in <module>
!!!     headscale.succeed("headscale users create test")
!!! 
!!! RequestedAssertionFailed: command `headscale users create test` failed (exit code 1)
```
Do you have an idea how to improve the current state of things?
