From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security-wrapper: Fix dependencies
Date: Sun, 08 Sep 2024 15:21:14 +0000
Message-ID: <338432.c2336724293@nixpkgs.nixlore.dev>
In-Reply-To: <338432@nixpkgs.nixlore.dev>
References: <338432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338432#issuecomment-2336724293
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The linux-headers are listed in nix-support/propagated-build-inputs though. Not sure if that's the offending reference or just meta information for the nix-store that there is a reference.

It's probably because `security-wrapper` is `pkgsStatic` I guess. It's putting all `buildInputs` in `propagatedBuildInputs` to be able to find dependencies when linked as a static library. That's not the case here so you can safely delete `$out/nix-support/propagated-build-inputs`.
