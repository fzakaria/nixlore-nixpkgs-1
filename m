From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages: don't propagate numpy_1 if also numpy_2 is supported
Date: Mon, 02 Sep 2024 00:37:48 +0000
Message-ID: <338334.c2323573231@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334#issuecomment-2323573231
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I like dotlambda's suggestion, `passthru.tests`.

The problem is that only works well if none of your dependencies propagate numpy.
In the other case a simple `override` won't work and you need `packageOverrides`. But then something like https://github.com/NixOS/nixpkgs/pull/327446#issuecomment-2323417416 feels like a better solution to me.
