From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should "unused code" that are "useful" in a file be removed (or commented out)?
Date: Wed, 31 Jul 2024 03:09:45 +0000
Message-ID: <331085.c2259553320@nixpkgs.nixlore.dev>
In-Reply-To: <331085@nixpkgs.nixlore.dev>
References: <331085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331085#issuecomment-2259553320
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Case 3. Unused argument in commonly used builder function
> 
> Arguments such as `pname`, `version`, `src` are not used directly, but are passed in as `{ ... }@args` and `args` is further passed to underlying builder function. `nixf-tidy` suggests these arguments should be deleted. #330589
> 
> Opposed view: ...
> 
> Supporting view: [#330589 (comment)](https://github.com/NixOS/nixpkgs/pull/330589#issuecomment-2254520334) They can cause problems, such as making arguments with a default value to be actually undefined

This part of the supporting view is weak.

The linked example ([#330589 (comment)](https://github.com/NixOS/nixpkgs/pull/330589#issuecomment-2254520334)) and potential problems do not apply to the mentioned unused arguments `pname`, `version` and `src` because presumably these three arguments do not use the pattern of the linked example.  Actually, I do not find any usage of such pattern for any of these three arguments in Nixpkgs.

To be clear, the pattern is to provide a default value for an argument (`{ pname ? "foo" }@args: ...`) and try to use that default value through `args.` (in `bar = args.pname or "foobar"`, `bar` is `"foobar"` if `pname` is not passed to the function).
