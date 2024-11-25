From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: remove references also in CA-derivations
Date: Mon, 25 Nov 2024 17:53:31 +0000
Message-ID: <354451.c2498677152@nixpkgs.nixlore.dev>
In-Reply-To: <354451@nixpkgs.nixlore.dev>
References: <354451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354451#issuecomment-2498677152
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I believe this patch is incorrect; it would mean that the disallowedReferences check would never trigger, even when we want it to.

I still don't believe it to be a _check_  but an actual _removal_ of build-outputs from the output. Just not for `ca-derivations`

> I do not think the correct fix is to sprinkle a workaround like this in every package that uses disallowedReferences across the tree for the sake of an experimental feature with known issues;

Agreed. Although I believe ca-derivations to be an important experimental feature, which we should try to make it work. The sprinkles are rather few anyway.
 
If #214044 actually fixes the issue, I would rather have that in `nixpkgs` as well.  @thufschmitt and @Ericson2314 what is your take on this?
