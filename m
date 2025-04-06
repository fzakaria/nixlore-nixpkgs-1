From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: fix build for armv7l & add neon support
Date: Sun, 06 Apr 2025 16:50:01 +0000
Message-ID: <396472.c2781508807@nixpkgs.nixlore.dev>
In-Reply-To: <396472@nixpkgs.nixlore.dev>
References: <396472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396472#issuecomment-2781508807
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you wrap this patch in a conditional? That way it would not require thousands of rebuilds. Like so:

```nix
patches = [
  ./darwin-__rdtsc.patch
] ++ lib.optionals stdenv.hostPlatform.isAarch [
  # TODO: remove if issue is solved:
  #   https://bitbucket.org/multicoreware/x265_git/issues/977/undefined-symbols-when-cross-building-for
  ./arm.patch
];
```
