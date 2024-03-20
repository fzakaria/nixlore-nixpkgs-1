From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add openssh as input and fix path to the ssh(1) executable
Date: Wed, 20 Mar 2024 13:52:54 +0000
Message-ID: <297154.c2009620962@nixpkgs.nixlore.dev>
In-Reply-To: <297154@nixpkgs.nixlore.dev>
References: <297154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297154#issuecomment-2009620962
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for chiming in, @vcunat, d'oh (to myself 🤦😅): of course you override `openssh`; although introducing a new `ssh` input might aid expressing more explicitly that _any_ ssh implementation may be suitable here.

The disadvantage of this approach is, creating unneeded explicit dependency between ssh, and got, which is not even present in the upstream sources itself either, so everytime ssh is bumped, this will also get rebuilt, and someone wanting to use a different SSH flavour have to override this themselves, and triggering a source rebuild.

I agree that we should consider upstream's advice to this problem (aka their blessing) esp. if we go for the patching it downstream part, or just submit an bug report on their bug tracker.
