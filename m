From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: check paths in pathWith with hasStorePathPrefix
Date: Sun, 20 Apr 2025 15:38:35 +0000
Message-ID: <387304.c2817226399@nixpkgs.nixlore.dev>
In-Reply-To: <387304@nixpkgs.nixlore.dev>
References: <387304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387304#issuecomment-2817226399
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is it acceptable to check the path with `hasStorePathPrefix`, which involves converting the option value to a path, or should I try to find an alternative solution that only operates on strings?
> 
> Hm, this could be a small regression. Using `discardStringContext` now would discard the context if it's a store-path. Which then means you can no longer nix-build it. Where this was possible before. I'd like to keep `isString` unless some concrete example can be shown why we need to discard the context.

The context is only discarded for the purpose of checking. The option value retains any context.
