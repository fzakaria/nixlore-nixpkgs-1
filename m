From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Thu, 10 Jul 2025 11:05:25 +0000
Message-ID: <419026.c3056958608@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3056958608
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this related to the [Rosetta translation](https://developer.apple.com/documentation/apple-silicon/about-the-rosetta-translation-environment) feature for x86 support on arm macs... Looks like the wrapper script is a shell script, which is maybe tripping up Rosetta? 🤔

I agree this probably isn't a regression caused by this PR. I suspect switching to the binary variant of `makeWrapper` may solve the issue, though.

The nixpkgs manuals already gives _other_ examples of where using a binary wrapper is required on darwin; _those_ examples aren't relevant here, but this seems to be a similar issue in practice.

https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper
