From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Defining variables with default values in package arguments can lead to problems
Date: Wed, 15 May 2024 13:36:58 +0000
Message-ID: <309892.c2112559276@nixpkgs.nixlore.dev>
In-Reply-To: <309892@nixpkgs.nixlore.dev>
References: <309892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309892#issuecomment-2112559276
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would say that if you need to pass `doCheck`, `src`, `patches` or other `mkDerivation` arguments, you are not calling a package but a package builder/factory, so you should not use `callPackage`.

So if you're doing a factory, but you still need a couple of inputs, that you'd rather not pass through, what would you recommend instead of auto-wiring with `callPackage`? Passing `pkgs` and selecting the dependencies yourself?

Is there room for a `callPackage` variant, that **doesn't** inject arguments, that have defaults?

Arguably in hindsight, wouldn't that have been a better behavior for `callPackage` in the first place?
