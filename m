From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle_9: init at 9.0.0
Date: Thu, 14 Aug 2025 19:59:54 +0000
Message-ID: <421047.c3189716199@nixpkgs.nixlore.dev>
In-Reply-To: <421047@nixpkgs.nixlore.dev>
References: <421047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421047#issuecomment-3189716199
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried bumping 3 semi-randomly selected packages (found via `git grep -l 'Gradle dependency lockfile'` as @liff suggested) and they all failed to build (either because they were using removed features of Gradle or using plugins that are not Gradle 9 compatible)

```
 $(nix-build . -A java-hamcrest.mitmCache.updateScript)
 $(nix-build . -A key.mitmCache.updateScript)
 $(nix-build . -A coulomb.mitmCache.updateScript)
```
