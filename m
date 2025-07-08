From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.systems.equals` is inefficient
Date: Tue, 08 Jul 2025 08:35:02 +0000
Message-ID: <421579.c3047908244@nixpkgs.nixlore.dev>
In-Reply-To: <421579@nixpkgs.nixlore.dev>
References: <421579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421579#issuecomment-3047908244
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though it’s worth noting that `lib.systems.equals` is often the wrong thing. I don’t know if `canExecute` is cheaper or more expensive.

Yeah either `canExecute` or, I suspect, in some cases `equals` could probably also be replaced with `xxxPlatform.config != yyyPlatform.config`. Avoiding `.equals` as much as possible should be the best way to work around its inefficiencies.
