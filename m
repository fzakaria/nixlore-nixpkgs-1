From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix env pass through with structured attrs
Date: Fri, 16 Aug 2024 09:49:55 +0000
Message-ID: <334772.c2293195896@nixpkgs.nixlore.dev>
In-Reply-To: <334772@nixpkgs.nixlore.dev>
References: <334772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334772#issuecomment-2293195896
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth, thanks for detailed answer! Unfortunately, I don’t have enough time to design and implement the proposed alternatives. Besides, and I’m not really a fan of how mkDerivation currently exposes all attributes right now. I think your PR #217243 was a move in the right direction.

For #334662, I’ll just use `applyPatches` instead of `srcOnly` to avoid dealing with `drvAttrs` altogether since `srcOnly` also does not filter `outputChecks`, `{,dis}allowed{Requisites,References}`, etc. I’m not sure if it’s worth keeping `srcOnly` in its current state given that it’s not really useful because of these edge cases. It’s not used much in Nixpkgs, so perhaps we can deprecated and eventually remove it?
