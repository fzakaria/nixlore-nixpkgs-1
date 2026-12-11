From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix musl build by disabling use of sbrk()
Date: Fri, 11 Dec 2026 22:04:09 +0000
Message-ID: <590228.c7636343690@nixpkgs.nixlore.dev>
In-Reply-To: <590228@nixpkgs.nixlore.dev>
References: <590228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590228#issuecomment-7636343690
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'm trying to reproduce the failure here, since I don't see it on my `powerpc64le-linux-musl` system; all of the profiling tests pass here. My guess is that the failure is limited to `isStatic`, but `pkgsStatic` doesn't work when `buildPlatform == hostPlatform && hostPlatform.isMusl`.
