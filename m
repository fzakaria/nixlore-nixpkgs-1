From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: 0.9.1 -> 0.10.2, ongoing cross fixes
Date: Sat, 30 Mar 2024 05:09:39 +0000
Message-ID: <298515.c2027919544@nixpkgs.nixlore.dev>
In-Reply-To: <298515@nixpkgs.nixlore.dev>
References: <298515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298515#issuecomment-2027919544
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it would be good to know that oil has a long term plan towards becoming, more boring?

I guess this depends on your definition of boring :) (folding since this is a tangent)
From resholve's perspective, I want a parser of sufficiently-high quality to drive a working shell, and ideally one that tries to do all it can statically at parse time.

From this perspective, a very-complete parser that is good about failing at parse time when it's confused is quite boring compared to a much-less-complete parser that enables us to silently and subtly corrupt scripts as we rewrite them.

I am not sure I would have arrived at them myself, but i think Andy's made a persuasive defense of his technical choices (and the ground he's covered also attests).

As of the latest (0.21.0) release the c++ translation is finally passing all of the spec tests that the python impl passes. We still have to solve for interchange, whether that's just passing a parse tree representation or writing a python extension to drive the parser--but in either case it should enable resholve itself to get more boring by moving off of the python2 implementation.
