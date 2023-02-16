From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plugins don't work well for nixpkgs or NixOS
Date: Thu, 16 Feb 2023 07:44:55 +0000
Message-ID: <295035.c1988793570@nixpkgs.nixlore.dev>
In-Reply-To: <295035@nixpkgs.nixlore.dev>
References: <295035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295035#issuecomment-1988793570
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another example providing a lot of reasoning and context to why this is a bad idea in general is at [NixOS/nixpkgs#55276](https://github.com/NixOS/nixpkgs/issues/55276).

Can you clarify what you think is a bad idea? Any controllable plugin loading at all? Or the one that does not provide a way to avoid version clash? Or `glibc` plugin loading?

I specifically picked `/run/opengl-driver` as a primary example as it's already there and causes problems. What do you see as an alternative to solving it?

Mechanically it feels natural to transform `/run/opengl-driver` to `$(basename /run/opengl-driver/${mesa.drivers.outPath)` and expose it as a `passthru` from `mesa`. That way we can have a chance of multiple `/run/opengl-driver/` instances to work.

I think `glibc` is a good mechanical example to make it *somehow* work. Even if it's not the best solution.
