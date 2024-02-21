From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Wed, 21 Feb 2024 23:47:32 +0000
Message-ID: <288841.c1958377602@nixpkgs.nixlore.dev>
In-Reply-To: <288841@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#issuecomment-1958377602
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've refactored it to use `--compiler=`, however that's only for the usage inside `buildDubPackage`.

There's an extra invocation of `dub build` in `generic.nix`, which mostly repeats what's being set inside `buildDubPackage`. Sadly, AFAICT, there's no `DUB_FLAGS` env-var, which automatically gets applied to all dub invocations, so I don't know, if there's a better way than duplication.
